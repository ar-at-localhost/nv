{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.bufferline = {
    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        event = mkDefault "DeferredUIEnter";
      };
    };

    settings = {
      options = {
        always_show_bufferline = true;
        offsets = [
          {
            filetype = "neo-tree";
            text = "Neo-tree";
            highlight = "Directory";
            text_align = "left";
          }
          {
            filetype = "snacks_layout_box";
          }
        ];
      };
    };
  };
}
