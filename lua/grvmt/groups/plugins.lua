local blend = require("grvmt.util").blend
local M = {}

-- Highlights for plugins. Defining groups for plugins that aren't installed is harmless.
function M.get(c, o)
  local bg_float = o.transparent and "NONE" or c.bg_dim
  local float = { fg = c.fg, bg = bg_float }
  local border = { fg = c.bg5, bg = bg_float }

  -- Completion kinds, shared by nvim-cmp (CmpItemKind*) and blink.cmp (BlinkCmpKind*)
  local kinds = {
    Text = c.fg, Method = c.blue, Function = c.blue, Constructor = c.yellow,
    Field = c.aqua, Variable = c.fg, Class = c.yellow, Interface = c.yellow,
    Module = c.yellow, Property = c.aqua, Unit = c.purple, Value = c.purple,
    Enum = c.yellow, Keyword = c.orange, Snippet = c.green, Color = c.purple,
    File = c.grey2, Reference = c.grey2, Folder = c.grey2, EnumMember = c.purple,
    Constant = c.purple, Struct = c.yellow, Event = c.orange, Operator = c.grey2,
    TypeParameter = c.yellow, Copilot = c.green,
  }

  local hl = {
    -- gitsigns ------------------------------------------------------------
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.blue },
    GitSignsDelete = { fg = c.red },
    GitSignsTopdelete = { fg = c.red },
    GitSignsChangedelete = { fg = c.orange },
    GitSignsUntracked = { fg = c.aqua },
    GitSignsAddLn = { bg = c.bg_green },
    GitSignsChangeLn = { bg = blend(c.blue, c.bg0, 0.12) },
    GitSignsDeleteLn = { bg = c.bg_red },
    GitSignsAddInline = { bg = blend(c.green, c.bg0, 0.3) },
    GitSignsChangeInline = { bg = blend(c.blue, c.bg0, 0.3) },
    GitSignsDeleteInline = { bg = blend(c.red, c.bg0, 0.3) },
    GitSignsCurrentLineBlame = { fg = c.grey0, italic = true },

    -- telescope -----------------------------------------------------------
    TelescopeNormal = float,
    TelescopeBorder = border,
    TelescopeTitle = { fg = c.yellow, bold = true },
    TelescopePromptNormal = { fg = c.fg, bg = c.bg1 },
    TelescopePromptBorder = { fg = c.bg1, bg = c.bg1 },
    TelescopePromptTitle = { fg = c.bg0, bg = c.yellow, bold = true },
    TelescopePromptPrefix = { fg = c.yellow },
    TelescopePromptCounter = { fg = c.grey1 },
    TelescopeResultsNormal = float,
    TelescopeResultsBorder = border,
    TelescopeResultsTitle = { fg = c.bg_dim, bg = bg_float },
    TelescopePreviewNormal = float,
    TelescopePreviewBorder = border,
    TelescopePreviewTitle = { fg = c.bg0, bg = c.green, bold = true },
    TelescopeSelection = { bg = c.bg3 },
    TelescopeSelectionCaret = { fg = c.yellow, bg = c.bg3 },
    TelescopeMultiSelection = { fg = c.purple },
    TelescopeMatching = { fg = c.orange, bold = true },

    -- fzf-lua / snacks picker ------------------------------------------------
    FzfLuaNormal = float,
    FzfLuaBorder = border,
    FzfLuaTitle = { fg = c.yellow, bold = true },
    FzfLuaCursorLine = { bg = c.bg3 },
    FzfLuaPreviewNormal = float,
    FzfLuaPreviewBorder = border,
    FzfLuaFzfMatch = { fg = c.orange, bold = true },
    SnacksPickerMatch = { fg = c.orange, bold = true },
    SnacksPickerDir = { fg = c.grey1 },
    SnacksPickerPathHidden = { fg = c.grey1 },
    SnacksPickerPathIgnored = { fg = c.grey0 },

    -- which-key -------------------------------------------------------------
    WhichKey = { fg = c.yellow },
    WhichKeyGroup = { fg = c.aqua },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeparator = { fg = c.grey0 },
    WhichKeyValue = { fg = c.grey1 },
    WhichKeyNormal = float,
    WhichKeyBorder = border,
    WhichKeyTitle = { fg = c.yellow, bg = bg_float, bold = true },

    -- indent guides -----------------------------------------------------------
    IblIndent = { fg = c.bg3, nocombine = true },
    IblWhitespace = { fg = c.bg3, nocombine = true },
    IblScope = { fg = c.grey0, nocombine = true },
    SnacksIndent = { fg = c.bg3, nocombine = true },
    SnacksIndentScope = { fg = c.grey0, nocombine = true },
    MiniIndentscopeSymbol = { fg = c.grey0 },
    MiniIndentscopePrefix = { nocombine = true },

    -- file explorers -----------------------------------------------------------
    NeoTreeNormal = { fg = c.fg, bg = c.bg_dim },
    NeoTreeNormalNC = { fg = c.fg, bg = c.bg_dim },
    NeoTreeEndOfBuffer = { fg = c.bg_dim, bg = c.bg_dim },
    NeoTreeDirectoryName = { fg = c.fg },
    NeoTreeDirectoryIcon = { fg = c.yellow },
    NeoTreeRootName = { fg = c.yellow, bold = true },
    NeoTreeIndentMarker = { fg = c.bg3 },
    NeoTreeDimText = { fg = c.grey0 },
    NeoTreeDotfile = { fg = c.grey1 },
    NeoTreeGitAdded = { fg = c.green },
    NeoTreeGitModified = { fg = c.blue },
    NeoTreeGitDeleted = { fg = c.red },
    NeoTreeGitUntracked = { fg = c.aqua },
    NeoTreeGitIgnored = { fg = c.grey0 },
    NeoTreeGitConflict = { fg = c.orange, bold = true },
    NeoTreeFloatBorder = border,
    NeoTreeTitleBar = { fg = c.bg0, bg = c.yellow },
    NvimTreeNormal = { fg = c.fg, bg = c.bg_dim },
    NvimTreeNormalNC = { fg = c.fg, bg = c.bg_dim },
    NvimTreeEndOfBuffer = { fg = c.bg_dim },
    NvimTreeFolderName = { fg = c.fg },
    NvimTreeOpenedFolderName = { fg = c.yellow, bold = true },
    NvimTreeEmptyFolderName = { fg = c.grey1 },
    NvimTreeFolderIcon = { fg = c.yellow },
    NvimTreeRootFolder = { fg = c.yellow, bold = true },
    NvimTreeIndentMarker = { fg = c.bg3 },
    NvimTreeSpecialFile = { fg = c.orange, underline = true },
    NvimTreeGitDirty = { fg = c.blue },
    NvimTreeGitNew = { fg = c.green },
    NvimTreeGitDeleted = { fg = c.red },
    NvimTreeGitIgnored = { fg = c.grey0 },
    OilDir = { fg = c.yellow },
    OilDirIcon = { fg = c.yellow },
    OilLink = { fg = c.aqua },
    OilLinkTarget = { fg = c.grey1 },
    OilHidden = { fg = c.grey1 },
    OilCreate = { fg = c.green },
    OilCopy = { fg = c.aqua },
    OilMove = { fg = c.orange },
    OilChange = { fg = c.blue },
    OilDelete = { fg = c.red },

    -- lazy.nvim / mason ---------------------------------------------------------
    LazyNormal = float,
    LazyBorder = border,
    LazyH1 = { fg = c.bg0, bg = c.yellow, bold = true },
    LazyH2 = { fg = c.yellow, bold = true },
    LazyButton = { fg = c.fg, bg = c.bg3 },
    LazyButtonActive = { fg = c.bg0, bg = c.yellow },
    LazyComment = { fg = c.grey1 },
    LazySpecial = { fg = c.orange },
    LazyProgressDone = { fg = c.yellow },
    LazyProgressTodo = { fg = c.bg3 },
    LazyReasonPlugin = { fg = c.orange },
    LazyReasonEvent = { fg = c.yellow },
    LazyReasonCmd = { fg = c.green },
    LazyReasonFt = { fg = c.purple },
    LazyReasonStart = { fg = c.fg },
    MasonNormal = float,
    MasonHeader = { fg = c.bg0, bg = c.yellow, bold = true },
    MasonHighlight = { fg = c.aqua },
    MasonHighlightBlock = { fg = c.bg0, bg = c.aqua },
    MasonHighlightBlockBold = { fg = c.bg0, bg = c.aqua, bold = true },
    MasonMuted = { fg = c.grey1 },
    MasonMutedBlock = { fg = c.grey1, bg = c.bg3 },

    -- noice / notify --------------------------------------------------------------
    NoiceCmdlinePopup = float,
    NoiceCmdlinePopupBorder = border,
    NoiceCmdlinePopupTitle = { fg = c.yellow, bg = bg_float },
    NoiceCmdlineIcon = { fg = c.yellow },
    NoiceConfirm = float,
    NoiceConfirmBorder = border,
    NoicePopupmenu = { fg = c.fg, bg = c.bg1 },
    NoicePopupmenuSelected = { bg = c.bg3 },
    NoicePopupmenuMatch = { fg = c.yellow, bold = true },
    NotifyBackground = float,

    -- motion plugins -----------------------------------------------------------------
    FlashBackdrop = { fg = c.grey0 },
    FlashMatch = { fg = c.fg, bg = c.bg_blue },
    FlashCurrent = { fg = c.bg0, bg = c.yellow },
    FlashLabel = { fg = c.bg0, bg = c.orange, bold = true },
    LeapBackdrop = { fg = c.grey0 },
    LeapMatch = { fg = c.fg, bg = c.bg_blue, bold = true },
    LeapLabelPrimary = { fg = c.bg0, bg = c.orange, bold = true },
    LeapLabelSecondary = { fg = c.bg0, bg = c.aqua, bold = true },
    HopNextKey = { fg = c.orange, bold = true },
    HopNextKey1 = { fg = c.aqua, bold = true },
    HopNextKey2 = { fg = c.green },
    HopUnmatched = { fg = c.grey0 },

    -- trouble / aerial / navic / treesitter-context ---------------------------------------
    TroubleNormal = { fg = c.fg, bg = c.bg_dim },
    TroubleNormalNC = { fg = c.fg, bg = c.bg_dim },
    TroubleText = { fg = c.fg },
    TroubleCount = { fg = c.purple, bg = c.bg3 },
    TroubleIndent = { fg = c.bg3 },
    TroublePos = { fg = c.grey1 },
    AerialLine = { bg = c.bg3 },
    AerialGuide = { fg = c.bg3 },
    NavicText = { fg = c.grey2 },
    NavicSeparator = { fg = c.grey0 },
    TreesitterContext = { bg = c.bg1 },
    TreesitterContextLineNumber = { fg = c.grey2, bg = c.bg1 },
    TreesitterContextBottom = { underline = true, sp = c.bg5 },
    TreesitterContextSeparator = { fg = c.bg5 },

    -- word under cursor / delimiters ---------------------------------------------------------
    IlluminatedWordText = { bg = c.bg3 },
    IlluminatedWordRead = { bg = c.bg3 },
    IlluminatedWordWrite = { bg = c.bg4, underline = true },
    MiniCursorword = { bg = c.bg3 },
    MiniCursorwordCurrent = { bg = c.bg3 },
    RainbowDelimiterRed = { fg = c.red },
    RainbowDelimiterYellow = { fg = c.yellow },
    RainbowDelimiterBlue = { fg = c.blue },
    RainbowDelimiterOrange = { fg = c.orange },
    RainbowDelimiterGreen = { fg = c.green },
    RainbowDelimiterViolet = { fg = c.purple },
    RainbowDelimiterCyan = { fg = c.aqua },

    -- debugging / testing ---------------------------------------------------------------
    DapBreakpoint = { fg = c.red },
    DapBreakpointCondition = { fg = c.yellow },
    DapBreakpointRejected = { fg = c.grey1 },
    DapLogPoint = { fg = c.blue },
    DapStopped = { fg = c.green },
    DapStoppedLine = { bg = c.bg_green },
    NvimDapVirtualText = { fg = c.grey1, italic = true },
    NeotestPassed = { fg = c.green },
    NeotestFailed = { fg = c.red },
    NeotestRunning = { fg = c.yellow },
    NeotestSkipped = { fg = c.blue },
    NeotestFile = { fg = c.aqua },
    NeotestDir = { fg = c.yellow },
    NeotestNamespace = { fg = c.purple },
    NeotestFocused = { bold = true, underline = true },
    NeotestIndent = { fg = c.bg5 },
    NeotestExpandMarker = { fg = c.bg5 },
    NeotestAdapterName = { fg = c.orange, bold = true },
    NeotestTest = { fg = c.fg },

    -- markdown rendering --------------------------------------------------------------------
    RenderMarkdownCode = { bg = c.bg_dim },
    RenderMarkdownCodeInline = { fg = c.green, bg = c.bg3 },
    RenderMarkdownBullet = { fg = c.orange },
    RenderMarkdownQuote = { fg = c.grey1 },
    RenderMarkdownLink = { fg = c.blue },
    RenderMarkdownDash = { fg = c.bg5 },
    RenderMarkdownTableHead = { fg = c.yellow, bold = true },
    RenderMarkdownTableRow = { fg = c.grey2 },
    RenderMarkdownChecked = { fg = c.green },
    RenderMarkdownUnchecked = { fg = c.grey1 },

    -- AI ghost text -----------------------------------------------------------------------------
    CopilotSuggestion = { fg = c.grey0, italic = true },
    CopilotAnnotation = { fg = c.grey0 },
    SnacksNotifierMinimal = float,

    -- start screens ---------------------------------------------------------------------------------
    DashboardHeader = { fg = c.yellow },
    DashboardFooter = { fg = c.grey1, italic = true },
    DashboardCenter = { fg = c.fg },
    DashboardShortCut = { fg = c.orange },
    DashboardIcon = { fg = c.yellow },
    AlphaHeader = { fg = c.yellow },
    AlphaButtons = { fg = c.fg },
    AlphaShortcut = { fg = c.orange },
    AlphaFooter = { fg = c.grey1, italic = true },
    SnacksDashboardHeader = { fg = c.yellow },
    SnacksDashboardFooter = { fg = c.grey1, italic = true },
    SnacksDashboardKey = { fg = c.orange },
    SnacksDashboardIcon = { fg = c.yellow },
    SnacksDashboardDesc = { fg = c.fg },
    SnacksDashboardDir = { fg = c.grey1 },
    SnacksDashboardFile = { fg = c.fg },
    SnacksDashboardSpecial = { fg = c.purple },
    SnacksDashboardTitle = { fg = c.yellow, bold = true },

    -- blink.cmp / nvim-cmp (non-kind groups) --------------------------------------------------------
    BlinkCmpMenu = { fg = c.fg, bg = c.bg1 },
    BlinkCmpMenuBorder = { fg = c.bg5, bg = c.bg1 },
    BlinkCmpMenuSelection = { bg = c.bg3, bold = true },
    BlinkCmpScrollBarThumb = { bg = c.grey0 },
    BlinkCmpScrollBarGutter = { bg = c.bg3 },
    BlinkCmpLabel = { fg = c.fg },
    BlinkCmpLabelDeprecated = { fg = c.grey1, strikethrough = true },
    BlinkCmpLabelMatch = { fg = c.yellow, bold = true },
    BlinkCmpLabelDetail = { fg = c.grey1 },
    BlinkCmpLabelDescription = { fg = c.grey1 },
    BlinkCmpSource = { fg = c.grey0 },
    BlinkCmpGhostText = { fg = c.grey0, italic = true },
    BlinkCmpDoc = float,
    BlinkCmpDocBorder = border,
    BlinkCmpDocSeparator = { fg = c.bg5, bg = bg_float },
    BlinkCmpDocCursorLine = { bg = c.bg3 },
    BlinkCmpSignatureHelp = float,
    BlinkCmpSignatureHelpBorder = border,
    BlinkCmpSignatureHelpActiveParameter = { fg = c.orange, bold = true },
    CmpItemAbbr = { fg = c.fg },
    CmpItemAbbrDeprecated = { fg = c.grey1, strikethrough = true },
    CmpItemAbbrMatch = { fg = c.yellow, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = c.yellow, bold = true },
    CmpItemMenu = { fg = c.grey1 },
    CmpGhostText = { fg = c.grey0, italic = true },
  }

  for kind, color in pairs(kinds) do
    hl["CmpItemKind" .. kind] = { fg = color }
    hl["BlinkCmpKind" .. kind] = { fg = color }
  end

  -- nvim-notify levels
  local notify = { ERROR = c.red, WARN = c.yellow, INFO = c.green, DEBUG = c.grey1, TRACE = c.purple }
  for level, color in pairs(notify) do
    hl["Notify" .. level .. "Border"] = { fg = blend(color, c.bg0, 0.4), bg = bg_float }
    hl["Notify" .. level .. "Icon"] = { fg = color }
    hl["Notify" .. level .. "Title"] = { fg = color }
    hl["Notify" .. level .. "Body"] = { fg = c.fg, bg = bg_float }
  end

  -- render-markdown heading colors (match @markup.heading.N.markdown)
  local heading = { c.orange, c.yellow, c.green, c.aqua, c.blue, c.purple }
  for i, color in ipairs(heading) do
    hl["RenderMarkdownH" .. i] = { fg = color, bold = true }
    hl["RenderMarkdownH" .. i .. "Bg"] = { bg = blend(color, c.bg0, 0.12) }
  end

  -- mini.nvim
  local mini = {
    MiniStatuslineModeNormal = { fg = c.bg0, bg = c.grey2, bold = true },
    MiniStatuslineModeInsert = { fg = c.bg0, bg = c.green, bold = true },
    MiniStatuslineModeVisual = { fg = c.bg0, bg = c.purple, bold = true },
    MiniStatuslineModeReplace = { fg = c.bg0, bg = c.red, bold = true },
    MiniStatuslineModeCommand = { fg = c.bg0, bg = c.orange, bold = true },
    MiniStatuslineModeOther = { fg = c.bg0, bg = c.aqua, bold = true },
    MiniStatuslineDevinfo = { fg = c.fg, bg = c.bg3 },
    MiniStatuslineFilename = { fg = c.grey2, bg = c.bg1 },
    MiniStatuslineFileinfo = { fg = c.fg, bg = c.bg3 },
    MiniStatuslineInactive = { fg = c.grey0, bg = c.bg1 },
    MiniTablineCurrent = { fg = c.fg, bg = c.bg3, bold = true },
    MiniTablineVisible = { fg = c.grey2, bg = c.bg1 },
    MiniTablineHidden = { fg = c.grey1, bg = c.bg1 },
    MiniTablineModifiedCurrent = { fg = c.yellow, bg = c.bg3, bold = true },
    MiniTablineModifiedVisible = { fg = c.yellow, bg = c.bg1 },
    MiniTablineModifiedHidden = { fg = c.grey1, bg = c.bg1 },
    MiniTablineFill = { bg = c.bg1 },
    MiniDiffSignAdd = { fg = c.green },
    MiniDiffSignChange = { fg = c.blue },
    MiniDiffSignDelete = { fg = c.red },
    MiniDiffOverAdd = { bg = c.bg_green },
    MiniDiffOverChange = { bg = blend(c.blue, c.bg0, 0.12) },
    MiniDiffOverDelete = { bg = c.bg_red },
    MiniFilesNormal = float,
    MiniFilesBorder = border,
    MiniFilesTitle = { fg = c.grey1, bg = bg_float },
    MiniFilesTitleFocused = { fg = c.yellow, bg = bg_float, bold = true },
    MiniFilesDirectory = { fg = c.yellow },
    MiniFilesFile = { fg = c.fg },
    MiniPickNormal = float,
    MiniPickBorder = border,
    MiniPickBorderText = { fg = c.yellow, bg = bg_float },
    MiniPickMatchCurrent = { bg = c.bg3 },
    MiniPickMatchRanges = { fg = c.orange, bold = true },
    MiniPickPrompt = { fg = c.fg, bg = bg_float },
    MiniStarterHeader = { fg = c.yellow },
    MiniStarterFooter = { fg = c.grey1, italic = true },
    MiniStarterItem = { fg = c.fg },
    MiniStarterItemBullet = { fg = c.grey0 },
    MiniStarterItemPrefix = { fg = c.orange },
    MiniStarterQuery = { fg = c.orange, bold = true },
    MiniStarterSection = { fg = c.grey2 },
    MiniStarterCurrent = {},
    MiniStarterInactive = { fg = c.grey1 },
    MiniClueBorder = border,
    MiniClueTitle = { fg = c.yellow, bg = bg_float, bold = true },
    MiniClueDescGroup = { fg = c.aqua },
    MiniClueDescSingle = { fg = c.fg },
    MiniClueNextKey = { fg = c.yellow },
    MiniClueNextKeyWithPostkeys = { fg = c.orange },
    MiniClueSeparator = { fg = c.bg5 },
    MiniTrailspace = { bg = c.red },
    MiniJump = { fg = c.bg0, bg = c.orange },
    MiniJump2dSpot = { fg = c.orange, bold = true },
    MiniHipatternsFixme = { fg = c.bg0, bg = c.red, bold = true },
    MiniHipatternsHack = { fg = c.bg0, bg = c.yellow, bold = true },
    MiniHipatternsTodo = { fg = c.bg0, bg = c.blue, bold = true },
    MiniHipatternsNote = { fg = c.bg0, bg = c.green, bold = true },
    MiniNotifyNormal = float,
    MiniNotifyBorder = border,
    MiniIconsAzure = { fg = c.blue },
    MiniIconsBlue = { fg = c.blue },
    MiniIconsCyan = { fg = c.aqua },
    MiniIconsGreen = { fg = c.green },
    MiniIconsGrey = { fg = c.grey2 },
    MiniIconsOrange = { fg = c.orange },
    MiniIconsPurple = { fg = c.purple },
    MiniIconsRed = { fg = c.red },
    MiniIconsYellow = { fg = c.yellow },
  }
  for k, v in pairs(mini) do
    hl[k] = v
  end

  return hl
end

return M
