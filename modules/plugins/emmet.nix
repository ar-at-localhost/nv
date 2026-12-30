{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.emmet = {
    enable = true;

    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        ft = mkDefault [
          "html"
          "css"
          "scss"
          "javascriptreact"
          "typescriptreact"
          "astro"
          "svelte"
          "xml"
          "mjml"
        ];
      };
    };
  };
}
