local M = {}

---@param opts? grvmt.Config
function M.setup(opts)
  require("grvmt.config").setup(opts)
end

function M.load()
  local opts = require("grvmt.config").options
  local c = require("grvmt.palette").get(opts)
  local util = require("grvmt.util")

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "grvmt"

  util.apply(require("grvmt.groups").get(c, opts))

  if opts.terminal_colors then
    local t = { c.bg5, c.red, c.green, c.yellow, c.blue, c.purple, c.aqua, c.grey2,
                c.grey0, c.red, c.green, c.yellow, c.blue, c.purple, c.aqua, c.fg }
    for i, color in ipairs(t) do
      vim.g["terminal_color_" .. (i - 1)] = color
    end
  end
end

--- Palette accessor for statuslines, bufferlines, etc.
function M.colors()
  local opts = require("grvmt.config").options
  return require("grvmt.palette").get(opts)
end

return M
