{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.gitsigns = {
    enable = true;

    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        cmd = mkDefault "Gitsigns";

        event = mkDefault [
          "BufReadPre"
          "BufNewFile"
        ];
      };
    };
  };
}
