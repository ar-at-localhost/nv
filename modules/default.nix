{
  config,
  pkgs,
  lib,
  ...
}: let
  inherit (lib) mkOption types;
  inherit (config.nv) root;
in {
  options.nv = {
    root = mkOption {
      default = null;
      description = ''
        Root directory for Nv (Nvim).

        This is where sessions, scratches, swap files, etc. will be stored.
        Setting this option overrides the default root detection, which may
        resolve to `.nvim/` in the current working directory based on root
        markers, such as `.git`.
      '';
      type = types.nullOr (types.either types.str types.rawLua);
      example = lib.literalExpression ''
        nv.root.__raw = "os.getenv('HOME')";
      '';
    };

    web-toolchain = mkOption {
      type = types.enum ["oxc" "biome"];
      default = "oxc";
      description = "Toolchain for web";
    };
  };

  imports = [
    ./dap.nix
    ./keys
    ./lsp.nix
    ./opts.nix
    ./plugins
    ./theme.nix
    ./tree-sitter.nix
  ];

  config = {
    nixpkgs.source = pkgs.path;
    extraConfigLuaPre = ''
      ${
        if root != null
        then
          (
            if builtins.isAttrs root
            then ''
              NP_ROOT = ${root.__raw};
            ''
            else ''
              NP_ROOT = "${root}";
            ''
          )
        else ""
      }
      ${builtins.readFile ./lua/root.lua}
    '';
    globals.mapleader = " ";

    clipboard = {
      register = "unnamedplus";
    };
  };
}
