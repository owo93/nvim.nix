{ lib, ... }: {
  vim = {
    statusline = {
      lualine = {
        enable = true;
        setupOpts = {
          options = {
            theme = "auto";
            component_separators = {
              left = "";
              right = "";
            };
            section_separators = {
              left = "";
              right = "";
            };
          };

          sections = {
            lualine_a = map lib.generators.mkLuaInline [
              # lua
              ''{ "mode", separator = { left = "", right = "" }, right_padding = 4 }''
            ];
            lualine_b = [ ];
            lualine_y = [ "lsp_status" ];
            lualine_z = map lib.generators.mkLuaInline [
              # lua
              ''{ "filetype", separator = { left = "", right = "" }, left_padding = 2 }''
            ];
          };
        };
      };
    };
  };
}
