{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.diffview = {
    enable = true;

    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        cmd = mkDefault [
          "DiffviewClose"
          "DiffviewFileHistory"
          "DiffviewOpen"
        ];
      };
    };
  };
}
