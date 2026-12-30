{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.colorizer = {
    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        cmd = mkDefault ["ColorizerAttachToBuffer" "ColorizerToggle"];

        ft = mkDefault [
          "astro"
          "css"
          "scss"
          "html"
          "lua"
          "javascript"
          "javascriptreact"
          "nix"
          "typescript"
          "typescriptreact"
          "svelte"
        ];
      };
    };

    settings = {
      user_commands = true;
      user_default_options = {
        names = false;
        tailwind = "both";
        tailwind_opts = {
          update_names = false;
        };
      };
    };
  };
}
