local M = {}

---@class grvmt.Config
M.defaults = {
  contrast = "hard", -- "hard" | "medium" | "soft"
  transparent = false, -- no background on Normal, floats, signcolumn...
  dim_inactive = false, -- darker background for inactive windows
  terminal_colors = true, -- set g:terminal_color_0..15
  undercurl = true, -- use undercurl for diagnostics / spell (else underline)
  italic = {
    comments = true,
    types = true, -- classes, types, modules
    builtins = true, -- builtin functions / variables (self, range, ...)
    keywords = false,
    strings = false,
  },
  --- Modify the palette before highlights are built: function(colors) end
  on_colors = nil,
  --- Modify or add highlight groups: function(highlights, colors) end
  on_highlights = nil,
}

M.options = vim.deepcopy(M.defaults)

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

return M
