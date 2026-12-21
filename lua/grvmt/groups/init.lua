local M = {}

local modules = { "editor", "syntax", "treesitter", "lsp", "plugins" }

function M.get(c, opts)
  local hl = {}
  for _, name in ipairs(modules) do
    for group, spec in pairs(require("grvmt.groups." .. name).get(c, opts)) do
      hl[group] = spec
    end
  end
  if opts.on_highlights then
    opts.on_highlights(hl, c)
  end
  return hl
end

return M
