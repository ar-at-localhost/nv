{
  config,
  lib,
  pkgs,
  ...
}: {
  options.nv.langs.rust.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Enable Rust language support";
  };

  config = lib.mkIf config.nv.langs.rust.enable {
    plugins.conform-nvim = {
      settings = {
        formatters_by_ft = {
          rust = ["rustfmt"];
        };
      };
    };

    lsp.servers.rust_analyzer = {
      enable = true;

      config = {
        settings = {
          rust-analyzer = {
            cargo = {
              allFeatures = true;

              buildScripts = {
                enable = true;
              };
            };

            check = {
              command = "clippy";
            };

            procMacro = {
              enable = true;
            };
          };
        };
      };
    };

    plugins.treesitter.grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
      rust
    ];
  };
}
