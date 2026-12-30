{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.ts-autotag = {
    enable = true;

    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        event = mkDefault [
          "BufReadPre"
          "BufNewFile"
        ];
      };
    };
  };
}
