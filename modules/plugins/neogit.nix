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
  };
}
