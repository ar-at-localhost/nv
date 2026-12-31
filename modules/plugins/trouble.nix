{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.trouble = {
    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        cmd = mkDefault ["Trouble"];
      };
    };

    settings = {
      focus = true;
      auto_close = true;
      auto_jump = true;
    };
  };
}
