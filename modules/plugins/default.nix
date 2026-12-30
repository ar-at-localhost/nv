{
  lazy,
  pkgs,
  ...
}: {
  imports = [
    ./auto-session.nix
    ./blink-cmp.nix
    ./bufferline.nix
    ./colorizer.nix
    ./conform.nix
    ./diffview.nix
    ./edgy.nix
    ./emmet.nix
    ./fzf-lua.nix
    ./gitsigns.nix
    ./grug-far.nix
    ./lualine.nix
    ./luasnip.nix
    ./mini.nix
    ./navic.nix
    ./neogit.nix
    ./neotree.nix
    ./noice.nix
    ./none-ls.nix
    ./snacks.nix
    ./trouble.nix
    ./ts-autotag.nix
    ./which-key.nix
  ];

  plugins = {
    auto-session.enable = true;
    blink-cmp.enable = true;
    bufferline.enable = true;
    colorizer.enable = true;
    conform-nvim.enable = true;
    edgy.enable = true;
    fzf-lua.enable = false;
    friendly-snippets.enable = true;
    grug-far.enable = true;
    lsp.enable = true;
    lsp-status.enable = true;
    lz-n.enable = lazy;
    lualine.enable = true;
    luasnip.enable = true;
    markview.enable = true;
    mini.enable = true;
    navic.enable = true;
    neo-tree.enable = true;
    noice.enable = true;
    none-ls.enable = true;
    nui.enable = true;
    snacks.enable = true;
    todo-comments.enable = true;
    ts-comments.enable = true;
    treesitter.enable = true;
    trouble.enable = true;
    web-devicons.enable = true;
    which-key.enable = true;
  };

  extraPlugins = with pkgs.vimPlugins; [
    plenary-nvim
    nvim-lsp-file-operations
  ];
}
