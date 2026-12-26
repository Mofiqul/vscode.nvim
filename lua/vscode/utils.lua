local utils = {}

---Sets the terminal colors to VS Code's defaults for the integrated terminal (`terminal.ansi*`).
---@param c table<string,string> palette from `vscode.colors.get_colors()`
---@param opts table `vscode.config.opts`
utils.terminal = function(c, opts)
    local is_dark = vim.o.background == "dark"

    -- black
    vim.g.terminal_color_0 = opts.transparent and "NONE" or (is_dark and c.d_black_1000 or c.l_black_1000)
    vim.g.terminal_color_8 = is_dark and c.d_gray_13000 or c.l_gray_5000

    -- red
    vim.g.terminal_color_1 = is_dark and c.d_red_3000 or c.l_red_5000
    vim.g.terminal_color_9 = is_dark and c.d_red_6000 or c.l_red_10000

    -- green
    vim.g.terminal_color_2 = is_dark and c.d_green_6000 or c.l_green_2000
    vim.g.terminal_color_10 = is_dark and c.d_green_10000 or c.l_green_8000

    -- yellow
    vim.g.terminal_color_3 = is_dark and c.d_yellow_7000 or c.l_brown_2000
    vim.g.terminal_color_11 = is_dark and c.d_yellow_8000 or c.l_yellow_5000

    -- blue
    vim.g.terminal_color_4 = is_dark and c.d_blue_6000 or c.l_blue_5000
    vim.g.terminal_color_12 = is_dark and c.d_blue_8000 or c.l_blue_14000

    -- magenta
    vim.g.terminal_color_5 = is_dark and c.d_pink_1000 or c.l_pink_1000
    vim.g.terminal_color_13 = is_dark and c.d_pink_2000 or c.l_pink_2000

    -- cyan
    vim.g.terminal_color_6 = is_dark and c.d_blue_13000 or c.l_blue_13000
    vim.g.terminal_color_14 = is_dark and c.d_blue_18000 or c.l_blue_18000

    -- white
    vim.g.terminal_color_7 = is_dark and c.d_gray_30000 or c.l_gray_2000
    vim.g.terminal_color_15 = is_dark and c.d_gray_30000 or c.l_gray_14000
end

return utils
