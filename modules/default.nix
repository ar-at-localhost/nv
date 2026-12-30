{
  config,
  pkgs,
  lib,
  ...
}: let
  inherit (lib) mkLiteralExpression mkOption types;
  inherit (config.nv) lazy project;
in {
  options.nv = {
    lazy = lib.mkEnableOption "Lazy loading";

    project = mkOption {
      description = ''
        Enable project-oriented behavior.

        When enabled, Nv detects whether the current working directory belongs to
        a development project (e.g. by the presence of a `.git/` directory) and
        applies project-oriented behavior.

        This is the original behavior and one of the motivations behind Nv.

        Set to `false` to opt out of project detection and use a more vanilla Vim
        experience.

        This does not disable project-specific configurations defined in your
        config. It only disables Nv's automatic project detection and the use of
        a project-local `.nvim/` directory for storing sessions, scratches, swaps,
        orgfiles, and other project-specific state.
      '';
      default = true;
      example = mkLiteralExpression "false";
      type = types.bool;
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
    _module.args = {
      inherit lazy project;
      inherit (lib) mkIf mkDefault;
    };

    nixpkgs.source = pkgs.path;
    globals.mapleader = " ";
    extraConfigLuaPre = builtins.readFile ./lua/root.lua;

    clipboard = {
      register = "unnamedplus";
    };
  };
}
