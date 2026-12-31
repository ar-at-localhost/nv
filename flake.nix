{
  description = "tw - Neovim Theme Watcher";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    self,
    ...
  } @ inputs: let
    inherit (inputs.nixpkgs) lib;
    sources = import ./npins;

    callFlake = src: inputs: let
      flake = import "${src}/flake.nix";
      self' =
        outputs
        // {
          outPath = src;
          inherit inputs outputs;
        };
      outputs = flake.outputs (inputs // {self = self';});
    in
      self';

    ldx = callFlake sources.ldx {inherit nixpkgs;};
    orgnomics = callFlake sources.orgnomics {inherit nixpkgs;};
    tw = callFlake sources.tw {inherit nixpkgs;};
    yalms = callFlake sources.yalms {inherit nixpkgs;};

    supportedSystems = [
      "x86_64-linux"
      "aarch64-linux"
    ];

    forEachSupportedSystem = f:
      lib.genAttrs supportedSystems (
        system:
          f {
            inherit self sources system;

            pkgs = import inputs.nixpkgs {
              inherit system;
              overlays = [
                ldx.overlays.default
                yalms.overlays.default
                tw.overlays.default
                orgnomics.overlays.default
              ];
            };
          }
      );

    mkOutputs = {
      pkgs,
      system,
      ...
    }: let
      base =
        inputs.nixvim.lib.evalNixvim
        {
          inherit system;
          modules = [self.nixvimModules.default];
          extraSpecialArgs = {
            inherit inputs sources pkgs;
          };
        };
    in {
      default = base.config.build.package;

      langed =
        (base.extendModules {
          modules = [
            {
              imports = [self.nixvimModules.langs.default];
              nv.langs.enableAll = true;
            }
          ];
        }).config.build.package;

      lazy =
        (base.extendModules {
          modules = [
            {
              nv = {
                lazy = true;
                project = false;
              };
            }
          ];
        }).config.build.package;

      vanilla =
        (base.extendModules {
          modules = [
            {
              nv.project = false;
            }
          ];
        }).config.build.package;

      web =
        (base.extendModules {
          modules = [
            {
              imports = [self.nixvimModules.langs.web];
              nv.langs.web.enable = true;
            }
          ];
        }).config.build.package;
    };
  in {
    apps = forEachSupportedSystem (
      {
        pkgs,
        system,
        ...
      }: let
        outputs = mkOutputs {inherit pkgs system;};
      in
        builtins.mapAttrs (_k: v: {
          type = "app";
          program = "${v}/bin/nvim";
        })
        outputs
    );

    devShells = forEachSupportedSystem (
      {pkgs, ...}: {
        default = pkgs.mkShell (let
          profile = pkgs.writeShellScriptBin "nvp" ''
            set -e
            rm -f startup.log startup-lazy.log

            run() {
              ${pkgs.nix}/bin/nix run ".#$1" -- +qa            # warm-up
              ${pkgs.nix}/bin/nix run ".#$1" -- --startuptime "$2" +qa
              echo "$1: $(grep 'NVIM STARTED' "$2" | tail -n1)"
            }

            run default startup.log
            run lazy startup-lazy.log
          '';
        in {
          packages = [pkgs.alejandra pkgs.ldx] ++ [profile];
          shellHook = ''
            ldx sync
            eval $(ldx env)
          '';
        });
      }
    );

    formatter = forEachSupportedSystem (
      {pkgs, ...}: pkgs.alejandra
    );

    packages = forEachSupportedSystem (
      {
        pkgs,
        system,
        ...
      }:
        (mkOutputs {inherit pkgs system;})
        // {
          yalms = pkgs.vimPlugins.yalms;
        }
    );

    overlays.default = nixpkgs.lib.composeManyExtensions [
      ldx.overlays.default
      orgnomics.overlays.default
      tw.overlays.default
      yalms.overlays.default
      (_: prev: (let
        outputs = mkOutputs {
          pkgs = prev;
          system = prev.stdenv.hostPlatform.system;
        };
      in {
        nv = outputs.default;
        nvl = outputs.langed;
        nvw = outputs.web;
      }))
    ];

    checks = forEachSupportedSystem (
      {
        pkgs,
        system,
        ...
      }:
        mkOutputs {inherit pkgs system;}
    );

    nixvimModules = {
      default = {
        imports = [
          ldx.nixvimModules.default
          orgnomics.nixvimModules.default
          tw.nixvimModules.default
          yalms.nixvimModules.default
          ./modules
        ];
      };

      langs = {
        default = ./modules/langs/default.nix;
        astro = ./modules/langs/astro.nix;
        cpp = ./modules/langs/cpp.nix;
        css = ./modules/langs/css.nix;
        docker = ./modules/langs/docker.nix;
        dotnet = ./modules/langs/dotnet.nix;
        javascript = ./modules/langs/javascript.nix;
        make = ./modules/langs/make.nix;
        mjml = ./modules/langs/mjml.nix;
        python = ./modules/langs/python.nix;
        rust = ./modules/langs/rust.nix;
        sql = ./modules/langs/sql.nix;
        svelte = ./modules/langs/svelte.nix;
        web = ./modules/langs/web.nix;
        xml = ./modules/langs/xml.nix;
      };

      xtras = {
        default = ./modules/xtras/default.nix;
        ci = ./modules/xtras/ci.nix;
        ldx = ./modules/xtras/ldx.nix;
        orgmode = ./modules/xtras/orgmode.nix;
        tw = ./modules/xtras/tw.nix;
        yalms = ./modules/xtras/yalms.nix;
        yarn-berry = ./modules/xtras/yarn-berry.nix;
      };
    };
  };
}
