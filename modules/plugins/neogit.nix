{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.neogit = {
    enable = true;

    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        cmd = mkDefault "Neogit";
      };
    };

    settings = {
      diff_viewer = "diffview";

      integrations = {
        diffview = true;
        snacks = true;
      };
    };
  };
}
