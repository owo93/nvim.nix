_: {
  vim = {
    undoFile.enable = true;
    globals = {
      mapleader = " ";
    };

    options = {
      exrc = true;
      secure = true;

      number = true;
      relativenumber = true;
      statuscolumn = " %l %s ";

      tabstop = 2;
      softtabstop = 2;
      expandtab = true;

      autoindent = true;
      shiftwidth = 2;

      foldcolumn = "0";
      foldlevel = 99;
      foldlevelstart = 99;
      foldenable = true;
      foldmethod = "expr";

      mouse = "nvi";
      cmdheight = 0;

      wrap = true;
    };

    clipboard = {
      enable = true;
      registers = "unnamedplus";
    };

    luaConfigRC.fillchars =
      # lua
      ''
        vim.opt.scrolloff = 999
        vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

        vim.opt.fillchars:append({ eob = " " })

        vim.diagnostic.config({ virtual_lines = true })
        vim.diagnostic.config({ virtual_text = false })
      '';
  };
}
