{ pkgs, ... }: {
  vim = {
    extraPlugins = {
      incline = {
        package = pkgs.vimPlugins.incline-nvim;
        setup =
          # lua
          ''
            local helpers = require("incline.helpers")
            local devicons = require('nvim-web-devicons')

            require('incline').setup({
              highlight = {
                groups = {
                  InclineNormal = { default = true, group = 'WinBar' },
                  InclineNormalNC = { default = true, group = 'WinbarNC' },
                },
              },

              render = function(props)
                local buf = vim.api.nvim_buf_get_name(props.buf)

                local parent = vim.fn.fnamemodify(buf, ':p:h:t')
                local filename = vim.fn.fnamemodify(buf, ':t')

                if filename == "" then
                  return nil
                end

                local ft_icon, ft_color = devicons.get_icon_color(filename)
                local modified = vim.bo[props.buf].modified

                local display_filename = modified and ("[+] " .. filename) or filename

                local icon_bg = ft_color or "#000000"
                local icon_fg = helpers.contrast_color(icon_bg)
                local display = (parent ~= "" and (parent .. "/") or "") .. filename

                if vim.api.nvim_get_option_value('modified', { buf = props.buf }) then
                  display = '[+] ' .. display
                end

                return {
                  ft_icon and { " ", ft_icon, "  ", guibg = icon_bg, guifg = icon_fg } or { " " },
                  { " " .. display .. " ", gui = "bold" },
                }
              end,
            })
          '';
      };
    };
  };
}
