<h1 align="center">vscode.nvim</h1>

vscode.nvim (formerly `codedark.nvim`) is a Lua port of [vim-code-dark](https://github.com/tomasiser/vim-code-dark) colorscheme for [neovim](https://github.com/neovim/neovim) with VScode's light and dark theme

![VSCode.nvim](./demo.png)

## Supported Plugins

- [BarBar](https://github.com/romgrk/barbar.nvim)
- [BufferLine](https://github.com/akinsho/nvim-bufferline.lua)
- [Dashboard](https://github.com/glepnir/dashboard-nvim)
- [Git Gutter](https://github.com/airblade/vim-gitgutter)
- [Git Signs](https://github.com/lewis6991/gitsigns.nvim)
- [Indent Blankline](https://github.com/lukas-reineke/indent-blankline.nvim)
- [LSP](https://github.com/neovim/nvim-lspconfig)
- [Lualine](https://github.com/hoob3rt/lualine.nvim)
- [Neotest](https://github.com/nvim-neotest/neotest)
- [Neogit](https://github.com/NeogitOrg/neogit)
- [NvimTree](https://github.com/kyazdani42/nvim-tree.lua)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [Treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [Trouble](https://github.com/folke/trouble.nvim)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [nvim-compe](https://github.com/hrsh7th/nvim-compe)
- [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui)
- [vim-illuminate](https://github.com/RRethy/vim-illuminate)
- [rainbow-delimiters](https://gitlab.com/HiPhish/rainbow-delimiters.nvim)
- [which-key](https://github.com/folke/which-key.nvim)
- [Snacks.indent](https://github.com/folke/snacks.nvim/blob/main/docs/indent.md)

## ⬇️ Installation

Install via package manager

```lua
-- Packer:
use "Mofiqul/vscode.nvim"
```

```vim
" Vim-Plug:
Plug 'Mofiqul/vscode.nvim'
```

## ⚠️ Warnings

The theme is manipulating the treesitter highlight queries as follows:

### JavaScript and TypeScript

```query
[
  "export"
] @keyword.import

[
  "break"
] @keyword.repeat

[
  "break"
] @keyword.conditional
```

this mimics the behavior of VSCode's default theme more closely. Be aware that
this is not a perfect solution but as far as we know, there is no better way to
achieve this and most popular themes are doing the same thing.

## 🚀 Usage

```lua
-- Lua:
-- For dark theme (neovim's default)
vim.o.background = "dark"
-- For light theme
vim.o.background = "light"

local c = require("vscode.colors").get_colors()
require("vscode").setup({
    -- Alternatively set style in setup
    -- style = "light"

    -- Enable transparent background
    transparent = true,

    -- Enable italic comment
    italic_comments = true,

    -- Enable italic inlay type hints
    italic_inlayhints = true,

    -- Underline `@markup.link.*` variants
    underline_links = true,

    -- Disable nvim-tree background color
    disable_nvimtree_bg = true,

    -- Apply theme colors to terminal
    terminal_colors = true,

    -- Override palette colors (see ./lua/vscode/colors.lua and "Palette" below).
    -- This replaces every use of that palette color, not one highlight group.
    color_overrides = {
        d_gray_16000 = "#FFFFFF", -- dark theme line numbers, ...
    },

    -- Override highlight groups (see ./lua/vscode/theme.lua)
    group_overrides = {
        -- this supports the same val table as vim.api.nvim_set_hl
        -- use colors from this colorscheme by requiring vscode.colors!
        Cursor = { fg=c.d_blue_2000, bg=c.d_green_7000, bold=true },
    }
})
-- require("vscode").load()

-- load the theme without affecting devicon colors.
vim.cmd.colorscheme "vscode"
```

If you are using [`lualine`](https://github.com/hoob3rt/lualine.nvim), you can also enable the provided theme:

```lua
require("lualine").setup({
    options = {
        -- ...
        theme = "vscode",
        -- ...
    },
})
```

[nvim-bufferline.lua](https://github.com/akinsho/nvim-bufferline.lua) setup for exact match as screenshots

```lua
require("bufferline").setup({
    options = {
        buffer_close_icon = "",
        close_command = "bdelete %d",
        close_icon = "",
        indicator = {
          style = "icon",
          icon = " ",
        },
        left_trunc_marker = "",
        modified_icon = "●",
        offsets = { { filetype = "NvimTree", text = "EXPLORER", text_align = "center" } },
        right_mouse_command = "bdelete! %d",
        right_trunc_marker = "",
        show_close_icon = false,
        show_tab_indicators = true,
    },
    highlights = {
        fill = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLineNC" },
        },
        background = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLine" },
        },
        buffer_visible = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
        buffer_selected = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
        separator = {
            fg = { attribute = "bg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLine" },
        },
        separator_selected = {
            fg = { attribute = "fg", highlight = "Special" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
        separator_visible = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLineNC" },
        },
        close_button = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLine" },
        },
        close_button_selected = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
        close_button_visible = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
    },
})
```

## Palette

Every color in [`lua/vscode/colors.lua`](./lua/vscode/colors.lua) is named `<theme>_<family>_<rank>`:

- **theme**: `d_` for the dark theme, `l_` for the light theme
- **family**: one of `black`, `white`, `gray`, `red`, `brown`, `orange`, `yellow`, `green`, `blue`, `purple`, `pink`
- **rank**: `1000`, `2000`, `3000`, … from darkest to lightest within that family. Ranks may have gaps: a
  color added later gets a free number between its neighbors (e.g. `1500`), so existing names never change.

For example `d_blue_10000` is the keyword blue of the dark theme. `require("vscode.colors").get_colors()` returns both
palettes regardless of `background`, so pick the one you need: `vim.o.background == "dark" and c.d_blue_10000 or c.l_blue_4000`.

> [!WARNING]
> Older versions used semantic names such as `vscBack` or `vscLineNumber`. Those keys no longer exist; `color_overrides`
> and `group_overrides` that use them must be updated to the new names.

## Switching theme

```vim
:lua require("vscode").load("light")
:lua require("vscode").load("dark")
```

## 🍭 Extra folder

- [Alacritty](https://github.com/alacritty/alacritty) color scheme
- [Foot](https://codeberg.org/dnkl/foot) color scheme
- [fzf](https://junegunn.github.io/fzf/) color scheme
- [galaxyline.nvim](https://github.com/glepnir/galaxyline.nvim) theme
- [Ghostty](https://ghostty.org/) color scheme
- [i3](https://i3wm.org/) and [Sway](https://swaywm.org/) color scheme
- [Kitty](https://sw.kovidgoyal.net/kitty/) color scheme
- Linux console color scheme
- [WezTerm](https://wezfurlong.org/wezterm/) color scheme
- [Windows Terminal](https://github.com/microsoft/terminal) color scheme
- [Xresources](https://wiki.debian.org/Xresources) color scheme
- [zathura](https://pwmt.org/projects/zathura/) color scheme

## Something is broken but I know how to fix it!

Pull requests are welcome! Feel free to send one with an explanation!

If your change touches colors, please run the tests (they need only `nvim` on
`PATH`):

```sh
tests/run.sh
```

If you changed colors on purpose, regenerate the affected snapshot and include
it in your PR:

```sh
nvim --headless --clean --cmd "set rtp+=$PWD" -l tests/snapshot.lua dark >tests/snapshots/dark.txt
nvim --headless --clean --cmd "set rtp+=$PWD" -l tests/snapshot.lua light >tests/snapshots/light.txt
```

If you added palette colors, also regenerate the palette snapshot. Give a new color a free rank between its
neighbors (e.g. `d_gray_1500`) instead of renumbering: users refer to palette keys in their config, and the tests
fail when an existing key is removed or changes value.

```sh
nvim --headless --clean --cmd "set rtp+=$PWD" -l tests/palette.lua >tests/snapshots/palette.txt
```

The snapshots in `tests/snapshots/` list every highlight group the theme defines
for the dark and light backgrounds, so an intentional color change shows up as a
small text diff in your PR — and an accidental one is caught before merge.
