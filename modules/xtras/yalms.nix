{
  config,
  lib,
  ...
}: let
  cfg = config;
in {
  options.nv.xtras.yalms.enable = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = "Enable Yalms extras";
  };

  config = lib.mkIf cfg.nv.xtras.yalms.enable {
    plugins.yalms.enable = true;
  };
}
