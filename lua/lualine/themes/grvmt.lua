local c = require("grvmt").colors()

local function mode(color)
  return {
    a = { fg = c.bg0, bg = color, gui = "bold" },
    b = { fg = c.fg, bg = c.bg3 },
    c = { fg = c.grey2, bg = c.bg1 },
  }
end

return {
  normal = mode(c.grey2),
  insert = mode(c.green),
  visual = mode(c.purple),
  replace = mode(c.red),
  command = mode(c.orange),
  terminal = mode(c.aqua),
  inactive = {
    a = { fg = c.grey0, bg = c.bg1 },
    b = { fg = c.grey0, bg = c.bg1 },
    c = { fg = c.grey0, bg = c.bg1 },
  },
}
