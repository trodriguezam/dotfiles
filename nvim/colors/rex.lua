-- Rex: palette indexes only, so Neovim follows whatever theme Rex shows, in
-- light and dark mode.
--
-- Colors shared with other programs come from the roles in
-- ~/.config/rex/roles.lua (r.*), which also explains the palette. The
-- numbers written here are Neovim's own choices: syntax on the usual ANSI
-- roles, cursor and mode block colors per mode (green tint 34 in normal mode,
-- not the theme's cursor), the selection in a yellow tint like the cursor in
-- visual mode (58; 100 is Search), and faint text and markdown headings.

vim.cmd.highlight("clear")
vim.g.colors_name = "rex"
vim.o.termguicolors = false

local r = dofile((vim.env.XDG_CONFIG_HOME or vim.env.HOME .. "/.config") .. "/rex/lua/roles.lua")
local bg, fg = r.background, r.text

local function hi(group, spec) vim.api.nvim_set_hl(0, group, spec) end

local groups = {
  -- Editor
  Normal = {},
  NormalNC = {},
  NormalFloat = { ctermbg = r.surface.panel },
  Cursor = { reverse = true },
  lCursor = { reverse = true },
  TermCursor = { reverse = true },
  CursorLine = { ctermbg = r.surface.line },
  CursorColumn = { ctermbg = r.surface.line },
  CursorLineNr = { ctermbg = r.surface.line, bold = true },
  LineNr = { ctermfg = r.dim },
  SignColumn = {},
  FoldColumn = { ctermfg = 239 },
  Folded = { ctermfg = r.dim, ctermbg = r.surface.line },
  ColorColumn = { ctermbg = r.surface.line },
  NonText = { ctermfg = 237 },
  Whitespace = { ctermfg = 237 },
  SpecialKey = { ctermfg = 239 },
  EndOfBuffer = { ctermfg = 237 },
  Conceal = { ctermfg = r.dim },
  WinSeparator = { ctermfg = r.dim },
  FloatBorder = { ctermfg = r.dim, ctermbg = r.surface.panel },
  FloatTitle = { ctermfg = 4, ctermbg = r.surface.panel, bold = true },
  FloatFooter = { ctermfg = r.dim, ctermbg = r.surface.panel },
  FloatShadow = { ctermbg = 232 },
  FloatShadowThrough = { ctermbg = 232 },
  Directory = { ctermfg = 4 },
  Title = { ctermfg = 4, bold = true },
  MatchParen = { ctermbg = 237, bold = true },
  Visual = { ctermbg = 58 },
  VisualNOS = { ctermbg = 58 },
  Search = { ctermbg = 100 },
  CurSearch = { ctermfg = bg, ctermbg = 11, bold = true },
  IncSearch = { link = "CurSearch" },
  Substitute = { link = "CurSearch" },
  QuickFixLine = { ctermbg = 235, bold = true },

  -- Popup menu
  Pmenu = { ctermbg = r.surface.panel },
  PmenuSel = { ctermbg = r.surface.raised, bold = true },
  PmenuMatch = { ctermfg = 4, ctermbg = r.surface.panel, bold = true },
  PmenuMatchSel = { ctermfg = 4, ctermbg = r.surface.raised, bold = true },
  PmenuKind = { ctermfg = r.dim, ctermbg = r.surface.panel },
  PmenuKindSel = { ctermfg = r.dim, ctermbg = r.surface.raised },
  PmenuExtra = { ctermfg = r.dim, ctermbg = r.surface.panel },
  PmenuExtraSel = { ctermfg = r.dim, ctermbg = r.surface.raised },
  PmenuSbar = { ctermbg = r.surface.panel },
  PmenuThumb = { ctermbg = 239 },
  PmenuBorder = { ctermfg = r.dim, ctermbg = r.surface.panel },

  -- Status, tab and window bars. MsgSeparator (the bar above :registers,
  -- :messages and other long output) links to StatusLine.
  StatusLine = { ctermbg = r.surface.bar },
  StatusLineNC = { ctermfg = r.dim, ctermbg = r.surface.panel },
  MsgSeparator = { ctermfg = 239, ctermbg = r.surface.bar },
  TabLine = { ctermfg = r.dim, ctermbg = r.surface.line },
  TabLineSel = { ctermfg = fg, bold = true },
  TabLineFill = { ctermbg = r.surface.line },
  WinBar = { bold = true },
  WinBarNC = { ctermfg = r.dim },

  -- Messages
  ModeMsg = { bold = true },
  MsgArea = {},
  MoreMsg = { ctermfg = r.success },
  Question = { ctermfg = r.success },
  OkMsg = { ctermfg = r.success },
  WarningMsg = { ctermfg = r.warning },
  ErrorMsg = { ctermfg = r.error },
  NvimInternalError = { ctermfg = bg, ctermbg = r.error },

  -- Syntax: the usual roles of the ANSI colors, which terminal themes are
  -- designed around. Keywords magenta, functions blue, types yellow, strings
  -- green, constants red, specials cyan; names and punctuation in the
  -- foreground.
  Comment = { ctermfg = r.dim },
  Constant = { ctermfg = 1 },
  String = { ctermfg = 2 },
  Character = { ctermfg = 2 },
  Identifier = {},
  Function = { ctermfg = 4 },
  Statement = { ctermfg = 5 },
  Operator = {},
  PreProc = { ctermfg = 5 },
  Type = { ctermfg = 3 },
  Special = { ctermfg = 6 },
  Delimiter = {},
  Underlined = { underline = true },
  Error = { ctermfg = r.error, bold = true },
  Todo = { ctermfg = 3, bold = true },

  ["@variable"] = {},
  ["@variable.builtin"] = { ctermfg = 1 },
  ["@variable.parameter"] = {},
  ["@variable.member"] = {},
  ["@property"] = {},
  ["@constructor"] = { ctermfg = 3 },
  ["@module"] = { ctermfg = 3 },
  ["@string.escape"] = { ctermfg = 6 },
  ["@string.special.url"] = { ctermfg = 6, underline = true },
  ["@tag"] = { ctermfg = 1 },
  ["@tag.attribute"] = { ctermfg = 3 },
  ["@tag.delimiter"] = { ctermfg = r.dim },
  ["@punctuation.special"] = { ctermfg = 6 },
  ["@markup.heading"] = { ctermfg = 4, bold = true },
  ["@markup.heading.1.delimiter.vimdoc"] = { ctermfg = r.dim, underdouble = true, nocombine = true },
  ["@markup.heading.2.delimiter.vimdoc"] = { ctermfg = r.dim, underline = true, nocombine = true },
  ["@markup.raw"] = { ctermfg = 2 },
  ["@markup.link"] = { ctermfg = 6 },
  ["@markup.link.url"] = { ctermfg = 6, underline = true },
  ["@markup.list"] = { ctermfg = 5 },
  ["@markup.list.checked"] = { ctermfg = 2 },
  ["@markup.list.unchecked"] = { ctermfg = r.dim },
  ["@markup.quote"] = { ctermfg = r.dim },
  ["@markup.italic"] = { italic = true },
  ["@markup.strong"] = { bold = true },
  ["@markup.strikethrough"] = { strikethrough = true },
  ["@markup.underline"] = { underline = true },
  ["@comment.todo"] = { link = "Todo" },
  ["@comment.note"] = { ctermfg = r.hint, bold = true },
  ["@comment.warning"] = { ctermfg = r.warning, bold = true },
  ["@comment.error"] = { ctermfg = r.error, bold = true },

  -- Diagnostics
  DiagnosticError = { ctermfg = r.error },
  DiagnosticWarn = { ctermfg = r.warning },
  DiagnosticInfo = { ctermfg = r.info },
  DiagnosticHint = { ctermfg = r.hint },
  DiagnosticOk = { ctermfg = r.success },
  DiagnosticUnderlineError = { undercurl = true },
  DiagnosticUnderlineWarn = { undercurl = true },
  DiagnosticUnderlineInfo = { underline = true },
  DiagnosticUnderlineHint = { underline = true },
  DiagnosticUnderlineOk = { underline = true },
  DiagnosticDeprecated = { strikethrough = true },
  DiagnosticUnnecessary = { ctermfg = r.dim },

  -- Diff and VCS: dim tints of green, yellow and red behind the text
  Added = { ctermfg = 2 },
  Changed = { ctermfg = 3 },
  Removed = { ctermfg = 1 },
  DiffAdd = { ctermbg = r.diff.add },
  DiffChange = { ctermbg = r.diff.change },
  DiffText = { ctermbg = r.diff.change_word, bold = true },
  DiffDelete = { ctermfg = 1, ctermbg = r.diff.delete },

  -- Spelling
  SpellBad = { undercurl = true },
  SpellCap = { undercurl = true },
  SpellLocal = { undercurl = true },
  SpellRare = { undercurl = true },

  -- Redraw debugging (:set redrawdebug)
  RedrawDebugNormal = { reverse = true },
  RedrawDebugClear = { ctermbg = 58 },
  RedrawDebugComposed = { ctermbg = 22 },
  RedrawDebugRecompose = { ctermbg = 52 },

  -- mini.statusline: the mode block takes the cursor's color for that mode
  -- (lua/core/cursor.lua), as in Helix.
  MiniStatuslineModeNormal = { ctermfg = fg, ctermbg = 34, bold = true },
  MiniStatuslineModeInsert = { ctermfg = bg, ctermbg = 2, bold = true },
  MiniStatuslineModeVisual = { ctermfg = bg, ctermbg = 3, bold = true },
  MiniStatuslineModeReplace = { ctermfg = bg, ctermbg = 1, bold = true },
  MiniStatuslineModeCommand = { ctermfg = fg, ctermbg = 34, bold = true },
  MiniStatuslineModeOther = { ctermfg = bg, ctermbg = 6, bold = true },
  MiniStatuslineDevinfo = { ctermbg = r.surface.raised },
  MiniStatuslineFilename = { ctermbg = r.surface.bar },
  MiniStatuslineFileinfo = { ctermbg = r.surface.raised },
  MiniStatuslineInactive = { ctermfg = r.dim, ctermbg = r.surface.line },

  -- render-markdown: headings in blue, magenta and cyan over a tint of the
  -- same hue; code on a raised surface; ==highlight== as a marker.
  RenderMarkdownH1 = { ctermfg = 4, bold = true },
  RenderMarkdownH2 = { ctermfg = 5, bold = true },
  RenderMarkdownH3 = { ctermfg = 6, bold = true },
  RenderMarkdownH4 = { bold = true },
  RenderMarkdownH5 = { bold = true },
  RenderMarkdownH6 = { bold = true },
  RenderMarkdownH1Bg = { ctermbg = 17 },
  RenderMarkdownH2Bg = { ctermbg = 53 },
  RenderMarkdownH3Bg = { ctermbg = 23 },
  RenderMarkdownH4Bg = { ctermbg = r.surface.raised },
  RenderMarkdownH5Bg = { ctermbg = r.surface.raised },
  RenderMarkdownH6Bg = { ctermbg = r.surface.raised },
  RenderMarkdownCode = { ctermbg = r.surface.code },
  RenderMarkdownCodeInline = { ctermfg = 2, ctermbg = r.surface.code },
  RenderMarkdownInlineHighlight = { ctermfg = bg, ctermbg = 3 },
  RenderMarkdownChecked = { ctermfg = 2 },
  RenderMarkdownUnchecked = { ctermfg = r.dim },
  RenderMarkdownBullet = { ctermfg = 5 },

  -- fzf-lua
  FzfLuaHeaderBind = { ctermfg = 3 },
  FzfLuaHeaderText = { ctermfg = 1 },
  FzfLuaPathColNr = { ctermfg = 6 },
  FzfLuaPathLineNr = { ctermfg = 2 },
  FzfLuaBufNr = { ctermfg = 3 },
  FzfLuaBufFlagCur = { ctermfg = 1 },
  FzfLuaBufFlagAlt = { ctermfg = 6 },
  FzfLuaTabTitle = { ctermfg = 4, bold = true },
  FzfLuaTabMarker = { ctermfg = 3 },
  FzfLuaLivePrompt = { ctermfg = 5 },
  FzfLuaLiveSym = { ctermfg = 5 },

  -- nvim-treesitter-context: a bar pinned to the top, like the status bar
  TreesitterContext = { ctermbg = r.surface.bar },
  TreesitterContextLineNumber = { ctermfg = r.dim, ctermbg = r.surface.bar },
}

for group, spec in pairs(groups) do hi(group, spec) end
