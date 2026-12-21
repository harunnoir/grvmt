# grvmt

A minimal take on Gruvbox Material for Neovim (0.10+; tuned for 0.11).
Warm dark background, few colors, italics for types and builtins, quiet UI chrome.

## Install (lazy.nvim)

```lua
{
  "harunnoir/grvmt",
  lazy = false,
  priority = 1000,
  config = function()
    require("grvmt").setup({
      contrast = "hard", -- "hard" | "medium" | "soft"
    })
    vim.cmd.colorscheme("grvmt")
  end,
}
```

## Options

```lua
require("grvmt").setup({
  contrast = "hard",
  transparent = false,
  dim_inactive = false,
  terminal_colors = true,
  undercurl = true,
  italic = { comments = true, types = true, builtins = true, keywords = false, strings = false },
  on_colors = function(c) c.yellow = "#e0b060" end,
  on_highlights = function(hl, c) hl.CursorLine = { bg = c.bg2 } end,
})
```

## Lualine

```lua
require("lualine").setup({ options = { theme = "grvmt" } })
```

## Layout

```
colors/grvmt.lua            :colorscheme entry point
lua/grvmt/init.lua          setup(), load(), colors()
lua/grvmt/config.lua        defaults + options
lua/grvmt/palette.lua       palette per contrast
lua/grvmt/util.lua          blend(), apply()
lua/grvmt/groups/           editor, syntax, treesitter, lsp, plugins
lua/lualine/themes/grvmt.lua
```

Covered: core UI, legacy syntax, treesitter captures, LSP semantic tokens, diagnostics,
inlay hints, plus gitsigns, telescope, fzf-lua, snacks, blink.cmp, nvim-cmp, neo-tree,
nvim-tree, oil, which-key, indent guides, lazy, mason, noice, notify, flash, leap,
trouble, aerial, dap, neotest, render-markdown, rainbow-delimiters, treesitter-context
and mini.nvim.
