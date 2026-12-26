local config = {}

local defaults = {
    -- "dark" or "light"; nil keeps the current `vim.o.background`
    style = nil,
    transparent = false,
    italic_comments = false,
    italic_inlayhints = false,
    underline_links = false,
    color_overrides = {},
    group_overrides = {},
    disable_nvimtree_bg = false,
    terminal_colors = true,
}

-- Legacy boolean `vim.g.*` globals, mapped to the option they set.
local legacy_globals = {
    vscode_transparent = "transparent",
    vscode_italic_comment = "italic_comments",
    vscode_italic_inlayhints = "italic_inlayhints",
    vscode_underline_links = "underline_links",
    vscode_disable_nvim_tree_bg = "disable_nvimtree_bg",
}

-- Reads the legacy globals the user actually set. Unset globals are skipped so
-- they don't overwrite the defaults.
local function read_legacy_globals()
    local opts = {}

    for global, option in pairs(legacy_globals) do
        local value = vim.g[global]

        if value ~= nil then
            opts[option] = value == true or value == 1
        end
    end

    return opts
end

config.opts = {}

-- Precedence, lowest to highest: defaults, legacy globals, `setup()` options.
---@param user_opts? table
config.setup = function(user_opts)
    config.opts = vim.tbl_extend("force", defaults, read_legacy_globals(), user_opts or {})
end

-- initialize config
config.setup()

return config
