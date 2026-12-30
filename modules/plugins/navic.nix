{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.navic = {
    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        event = mkDefault "DeferredUIEnter";
      };
    };

    settings = {
      lsp.auto_attach = true;
    };
  };
}
