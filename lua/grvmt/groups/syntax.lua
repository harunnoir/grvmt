local M = {}

-- Vim's classic syntax groups. Everything else (treesitter, LSP) falls back here.
function M.get(c, o)
  local it = o.italic
  return {
    Comment = { fg = c.grey1, italic = it.comments },
    SpecialComment = { fg = c.grey1, italic = it.comments },
    Todo = { fg = c.bg0, bg = c.blue, bold = true },

    Constant = { fg = c.purple },
    String = { fg = c.green, italic = it.strings },
    Character = { fg = c.green },
    Number = { fg = c.purple },
    Boolean = { fg = c.purple },
    Float = { fg = c.purple },

    Identifier = { fg = c.fg },
    Function = { fg = c.fg },

    Statement = { fg = c.yellow, italic = it.keywords },
    Conditional = { fg = c.yellow, italic = it.keywords },
    Repeat = { fg = c.yellow, italic = it.keywords },
    Label = { fg = c.yellow },
    Keyword = { fg = c.yellow, italic = it.keywords },
    Exception = { fg = c.yellow, italic = it.keywords },
    Operator = { fg = c.grey2 },

    PreProc = { fg = c.orange },
    Include = { fg = c.yellow, italic = it.keywords },
    Define = { fg = c.orange },
    Macro = { fg = c.orange },
    PreCondit = { fg = c.orange },

    Type = { fg = c.yellow, italic = it.types },
    StorageClass = { fg = c.yellow, italic = it.keywords },
    Structure = { fg = c.yellow, italic = it.types },
    Typedef = { fg = c.yellow, italic = it.types },

    Special = { fg = c.orange },
    SpecialChar = { fg = c.orange },
    Tag = { fg = c.yellow },
    Delimiter = { fg = c.grey2 },
    Debug = { fg = c.orange },

    Underlined = { fg = c.blue, underline = true },
    Ignore = { fg = c.grey0 },
    Error = { fg = c.red },
  }
end

return M
