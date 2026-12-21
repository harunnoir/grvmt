local M = {}

-- Only groups whose Neovim default link doesn't match the minimal look are set.
function M.get(c, o)
  local it = o.italic
  local heading = { c.orange, c.yellow, c.green, c.aqua, c.blue, c.purple }

  local hl = {
    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { fg = c.purple, italic = it.builtins },
    ["@variable.parameter"] = { fg = c.fg },
    ["@variable.parameter.builtin"] = { fg = c.purple, italic = it.builtins },
    ["@variable.member"] = { fg = c.fg },

    ["@constant"] = "Constant",
    ["@constant.builtin"] = { fg = c.purple, italic = it.builtins },
    ["@constant.macro"] = "Macro",

    ["@module"] = { fg = c.fg, italic = it.types },
    ["@module.builtin"] = { fg = c.fg, italic = it.types },
    ["@label"] = "Label",

    ["@string.documentation"] = { fg = c.grey1, italic = it.comments },
    ["@string.escape"] = { fg = c.orange },
    ["@string.regexp"] = { fg = c.orange },
    ["@string.special"] = { fg = c.orange },
    ["@string.special.url"] = { fg = c.blue, underline = true },
    ["@string.special.path"] = { fg = c.green },

    ["@type"] = "Type",
    ["@type.builtin"] = { fg = c.yellow, italic = it.builtins },
    ["@type.qualifier"] = "Keyword",
    ["@attribute"] = { fg = c.orange },
    ["@attribute.builtin"] = { fg = c.orange },
    ["@property"] = { fg = c.fg },

    ["@function"] = "Function",
    ["@function.builtin"] = { fg = c.yellow, italic = it.builtins },
    ["@function.macro"] = "Macro",
    ["@constructor"] = { fg = c.yellow },

    ["@operator"] = "Operator",
    ["@keyword.exception"] = "Exception",
    ["@keyword.directive"] = "PreProc",
    ["@keyword.directive.define"] = "Define",

    ["@punctuation.delimiter"] = "Delimiter",
    ["@punctuation.bracket"] = "Delimiter",
    ["@punctuation.special"] = { fg = c.orange },

    ["@comment.error"] = { fg = c.bg0, bg = c.red, bold = true },
    ["@comment.warning"] = { fg = c.bg0, bg = c.yellow, bold = true },
    ["@comment.todo"] = { fg = c.bg0, bg = c.blue, bold = true },
    ["@comment.note"] = { fg = c.bg0, bg = c.green, bold = true },

    ["@tag"] = "Tag",
    ["@tag.builtin"] = "Tag",
    ["@tag.attribute"] = { fg = c.fg, italic = it.types },
    ["@tag.delimiter"] = "Delimiter",

    ["@diff.plus"] = "Added",
    ["@diff.minus"] = "Removed",
    ["@diff.delta"] = "Changed",

    -- Markup (markdown, help, ...)
    ["@markup"] = { fg = c.fg },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.heading"] = { fg = c.yellow, bold = true },
    ["@markup.link"] = { fg = c.blue },
    ["@markup.link.label"] = { fg = c.blue },
    ["@markup.link.url"] = { fg = c.blue, underline = true },
    ["@markup.raw"] = { fg = c.green },
    ["@markup.raw.block"] = { fg = c.fg },
    ["@markup.list"] = { fg = c.orange },
    ["@markup.list.checked"] = { fg = c.green },
    ["@markup.list.unchecked"] = { fg = c.grey1 },
    ["@markup.quote"] = { fg = c.grey1, italic = true },
    ["@markup.math"] = { fg = c.aqua },
  }

  for i, color in ipairs(heading) do
    hl["@markup.heading." .. i .. ".markdown"] = { fg = color, bold = true }
  end

  return hl
end

return M
