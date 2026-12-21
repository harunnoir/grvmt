local blend = require("grvmt.util").blend
local M = {}

function M.get(c, o)
  local function curl(sp)
    return o.undercurl and { undercurl = true, sp = sp } or { underline = true, sp = sp }
  end

  local levels = { Error = c.red, Warn = c.yellow, Info = c.blue, Hint = c.aqua, Ok = c.green }

  local hl = {
    -- References / hints / lenses -----------------------------------------
    LspReferenceText = { bg = c.bg3 },
    LspReferenceRead = { bg = c.bg3 },
    LspReferenceWrite = { bg = c.bg4, underline = true },
    LspReferenceTarget = { bg = c.bg3 },
    LspInlayHint = { fg = c.grey0, bg = c.bg1, italic = true },
    LspCodeLens = { fg = c.grey0 },
    LspCodeLensSeparator = { fg = c.bg5 },
    LspSignatureActiveParameter = { fg = c.orange, bold = true, underline = true },
    LspInfoBorder = "FloatBorder",

    -- Diagnostics (extras) -------------------------------------------------
    DiagnosticDeprecated = { strikethrough = true, sp = c.red },
    DiagnosticUnnecessary = { fg = c.grey1 },

    -- Semantic tokens: keep the treesitter look, only map what differs -----
    ["@lsp.type.comment"] = {},
    ["@lsp.type.selfParameter"] = "@variable.builtin",
    ["@lsp.type.builtinType"] = "@type.builtin",
    ["@lsp.type.typeParameter"] = "Type",
    ["@lsp.type.decorator"] = "@attribute",
    ["@lsp.typemod.function.defaultLibrary"] = "@function.builtin",
    ["@lsp.typemod.method.defaultLibrary"] = "@function.builtin",
    ["@lsp.typemod.variable.defaultLibrary"] = "@variable.builtin",
    ["@lsp.typemod.type.defaultLibrary"] = "@type.builtin",
    ["@lsp.typemod.class.defaultLibrary"] = "@type.builtin",
    ["@lsp.mod.deprecated"] = "DiagnosticDeprecated",
  }

  for name, color in pairs(levels) do
    hl["Diagnostic" .. name] = { fg = color }
    hl["DiagnosticFloating" .. name] = { fg = color }
    hl["DiagnosticSign" .. name] = { fg = color }
    hl["DiagnosticVirtualText" .. name] = { fg = color, bg = blend(color, c.bg0, 0.1) }
    hl["DiagnosticVirtualLines" .. name] = { fg = color }
    hl["DiagnosticUnderline" .. name] = curl(color)
  end

  return hl
end

return M
