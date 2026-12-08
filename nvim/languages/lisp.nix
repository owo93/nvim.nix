_: {
  vim.languages.lisp = {
    enable = true;
    format.type = [ "emacs" ];
  };

  vim.formatter.conform-nvim.setupOpts.formatters_by_ft.lisp = [ "emacs" ];
}
