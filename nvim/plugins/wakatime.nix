{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.vim.wakatime.enable = lib.mkEnableOption "vim-wakatime plugin";
  config = lib.mkIf config.vim.wakatime.enable {
    vim.extraPlugins = {
      vim-wakatime = {
        package = pkgs.vimPlugins.vim-wakatime;
      };
    };
  };
}
