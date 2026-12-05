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

    lsp.servers.rust-analyzer = {
      enable = true;

      config = {
        settings = {
          check = {
            command = "clippy";
          };
        };
      };
    };

    plugins.treesitter.grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
      rust
    ];
  };
}
