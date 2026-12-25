{ pkgs, lib, ... }:
let
  inherit (lib.nvim.dag) entryBefore;
in
{
  vim = {
    theme = lib.mkDefault {
      enable = false;
    };

    # Additional themes to install:
    extraPlugins = {
      solarized-osaka = {
        package = pkgs.vimPlugins.solarized-osaka-nvim;
        setup =
          # lua
          ''
            require("solarized-osaka").setup({
              transparent = true,
              styles = {
                functions = { bold = true },
                comments = { italic = true },
              };
            })
          '';
      };
    };

    luaConfigRC.theme = lib.mkDefault (
      entryBefore [ "pluginConfigs" "lazyConfigs" ] ''
        vim.cmd.colorscheme("solarized-osaka")
      ''
    );
  };
}
