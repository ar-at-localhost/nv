{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.luasnip = {
    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        event = mkDefault "InsertEnter";
      };
    };

    settings = {
      enable_autosnippets = true;
    };
  };
}
