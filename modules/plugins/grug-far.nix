{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.grug-far = {
    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        cmd = mkDefault ["GrugFar" "GrugFarWithin"];
      };
    };

    settings.headerMaxWidth = 80;
  };
}
