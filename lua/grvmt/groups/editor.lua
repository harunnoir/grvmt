local blend = require("grvmt.util").blend
local M = {}

function M.get(c, o)
  local bg = o.transparent and "NONE" or c.bg0
  local bg_float = o.transparent and "NONE" or c.bg_dim
  local bg_nc = o.dim_inactive and c.bg_dim or bg

  local function curl(sp)
    return o.undercurl and { undercurl = true, sp = sp } or { underline = true, sp = sp }
  end

  return {
    -- Base ---------------------------------------------------------------
    Normal = { fg = c.fg, bg = bg },
    NormalNC = { fg = c.fg, bg = bg_nc },
    NormalFloat = { fg = c.fg, bg = bg_float },
    FloatBorder = { fg = c.bg5, bg = bg_float },
    FloatTitle = { fg = c.yellow, bg = bg_float, bold = true },
    FloatFooter = { fg = c.grey1, bg = bg_float },
    MsgArea = { fg = c.fg },
    MsgSeparator = { fg = c.bg5, bg = bg },
    ErrorMsg = { fg = c.red, bold = true },
    WarningMsg = { fg = c.yellow },
    ModeMsg = { fg = c.fg, bold = true },
    MoreMsg = { fg = c.green },
    OkMsg = { fg = c.green },
    StderrMsg = { fg = c.red },
    StdoutMsg = { fg = c.fg },
    Question = { fg = c.yellow },
    Title = { fg = c.yellow, bold = true },
    Directory = { fg = c.yellow },
    NvimInternalError = { fg = c.red, bg = c.red },

    -- Cursor / lines ----------------------------------------------------
    Cursor = { reverse = true },
    lCursor = { reverse = true },
    CursorIM = { reverse = true },
    TermCursor = { reverse = true },
    CursorLine = { bg = c.bg1 },
    CursorColumn = { bg = c.bg1 },
    ColorColumn = { bg = c.bg1 },
    CursorLineNr = { fg = c.yellow, bg = c.bg1, bold = true },
    CursorLineSign = { bg = c.bg1 },
    CursorLineFold = { bg = c.bg1 },
    LineNr = { fg = c.grey0 },
    LineNrAbove = { fg = c.grey0 },
    LineNrBelow = { fg = c.grey0 },
    SignColumn = { fg = c.grey0, bg = bg },
    FoldColumn = { fg = c.grey0, bg = bg },
    Folded = { fg = c.grey1, bg = c.bg1 },
    EndOfBuffer = { fg = bg },

    -- Selection / search ------------------------------------------------
    Visual = { bg = c.bg3 },
    VisualNOS = { bg = c.bg3 },
    Search = { bg = c.bg_yellow },
    IncSearch = { fg = c.bg0, bg = c.yellow },
    CurSearch = { fg = c.bg0, bg = c.yellow, bold = true },
    Substitute = { fg = c.bg0, bg = c.orange },
    MatchParen = { bg = c.bg5, bold = true },
    SnippetTabstop = { bg = c.bg3 },
    QuickFixLine = { bg = c.bg3, bold = true },

    -- Invisible characters ---------------------------------------------
    NonText = { fg = c.bg5 },
    Whitespace = { fg = c.bg5 },
    SpecialKey = { fg = c.bg5 },
    Conceal = { fg = c.grey0 },

    -- Popup menu / completion ------------------------------------------
    Pmenu = { fg = c.fg, bg = c.bg1 },
    PmenuSel = { fg = c.fg, bg = c.bg3, bold = true },
    PmenuKind = { fg = c.grey2, bg = c.bg1 },
    PmenuKindSel = { fg = c.yellow, bg = c.bg3 },
    PmenuExtra = { fg = c.grey1, bg = c.bg1 },
    PmenuExtraSel = { fg = c.grey2, bg = c.bg3 },
    PmenuMatch = { fg = c.yellow, bg = c.bg1, bold = true },
    PmenuMatchSel = { fg = c.yellow, bg = c.bg3, bold = true },
    PmenuSbar = { bg = c.bg3 },
    PmenuThumb = { bg = c.grey0 },
    ComplMatchIns = { fg = c.grey1 },
    WildMenu = { fg = c.bg0, bg = c.yellow },

    -- Statusline / tabline / winbar ------------------------------------
    StatusLine = { fg = c.grey2, bg = c.bg1 },
    StatusLineNC = { fg = c.grey0, bg = c.bg1 },
    StatusLineTerm = { fg = c.grey2, bg = c.bg1 },
    StatusLineTermNC = { fg = c.grey0, bg = c.bg1 },
    WinBar = { fg = c.grey2, bg = bg },
    WinBarNC = { fg = c.grey0, bg = bg_nc },
    WinSeparator = { fg = c.bg3, bg = "NONE" },
    VertSplit = { fg = c.bg3, bg = "NONE" },
    TabLine = { fg = c.grey1, bg = c.bg1 },
    TabLineSel = { fg = c.fg, bg = c.bg3, bold = true },
    TabLineFill = { fg = c.grey1, bg = c.bg1 },

    -- Spell -------------------------------------------------------------
    SpellBad = curl(c.red),
    SpellCap = curl(c.yellow),
    SpellLocal = curl(c.aqua),
    SpellRare = curl(c.purple),

    -- Diff --------------------------------------------------------------
    DiffAdd = { bg = c.bg_green },
    DiffChange = { bg = blend(c.blue, c.bg0, 0.12) },
    DiffDelete = { bg = c.bg_red },
    DiffText = { bg = blend(c.blue, c.bg0, 0.3) },
    Added = { fg = c.green },
    Changed = { fg = c.blue },
    Removed = { fg = c.red },
    diffAdded = { fg = c.green },
    diffRemoved = { fg = c.red },
    diffChanged = { fg = c.blue },
    diffOldFile = { fg = c.yellow },
    diffNewFile = { fg = c.orange },
    diffFile = { fg = c.blue },
    diffLine = { fg = c.grey1 },
    diffIndexLine = { fg = c.purple },

    -- :checkhealth ------------------------------------------------------
    healthError = { fg = c.red },
    healthSuccess = { fg = c.green },
    healthWarning = { fg = c.yellow },
  }
end

return M
