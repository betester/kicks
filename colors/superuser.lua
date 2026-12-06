-- superuser.nvim — a monkeytype "superuser"-inspired colorscheme
-- Design rules (borrowed from monkeytype):
--   * One loud accent (the green). Everything else is calm.
--   * "sub" colour for anything you don't need to read (comments, punctuation, gutters).
--   * Text is near-white mint so long sessions don't fatigue.
--   * Bold for structure (keywords, fn names), italics only for comments / params.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "superuser"

local c = {
  -- surfaces
  bg_dark   = "#1f2229", -- floats, statusline, sidebars
  bg        = "#262a33", -- monkeytype bg
  bg_hl     = "#2d323c", -- cursorline
  bg_vis    = "#34404a", -- visual selection
  border    = "#3a4150",

  -- greys ("sub" family)
  sub_dim   = "#3d4a56", -- whitespace, indent guides
  sub       = "#526777", -- monkeytype sub: comments, line numbers
  sub_lt    = "#7d93a3", -- punctuation, operators

  -- text
  text      = "#e5f7ef", -- monkeytype text
  text_dim  = "#b9cbc3", -- variables / fields

  -- accents
  main      = "#43ffaf", -- monkeytype main: keywords, cursor, mode
  mint      = "#a6f5d6", -- functions
  cyan      = "#6fc7da", -- types
  amber     = "#f0cb85", -- strings
  peach     = "#ff9f7f", -- numbers, constants
  lilac     = "#b9a6f2", -- macros, attributes, lifetimes
  red       = "#ff5f5f", -- monkeytype error
  yellow    = "#f5d66b", -- warnings
  blue      = "#7aa8ff", -- info
  none      = "NONE",
}

local function hl(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- Editor UI -----------------------------------------------------------------
local ui = {
  Normal        = { fg = c.text, bg = c.bg },
  NormalNC      = { fg = c.text, bg = c.bg },
  NormalFloat   = { fg = c.text, bg = c.bg_dark },
  FloatBorder   = { fg = c.border, bg = c.bg_dark },
  FloatTitle    = { fg = c.main, bg = c.bg_dark, bold = true },
  Cursor        = { fg = c.bg, bg = c.main },
  lCursor       = { link = "Cursor" },
  TermCursor    = { link = "Cursor" },
  CursorLine    = { bg = c.bg_hl },
  CursorColumn  = { bg = c.bg_hl },
  ColorColumn   = { bg = c.bg_hl },
  LineNr        = { fg = c.sub_dim },
  LineNrAbove   = { fg = c.sub_dim },
  LineNrBelow   = { fg = c.sub_dim },
  CursorLineNr  = { fg = c.main, bold = true },
  SignColumn    = { bg = c.none },
  FoldColumn    = { fg = c.sub_dim },
  Folded        = { fg = c.sub, bg = c.bg_hl, italic = true },
  VertSplit     = { fg = c.border },
  WinSeparator  = { fg = c.border },
  EndOfBuffer   = { fg = c.bg },
  NonText       = { fg = c.sub_dim },
  Whitespace    = { fg = c.sub_dim },
  SpecialKey    = { fg = c.sub_dim },
  Visual        = { bg = c.bg_vis },
  VisualNOS     = { bg = c.bg_vis },
  Search        = { fg = c.bg, bg = c.amber },
  IncSearch     = { fg = c.bg, bg = c.main, bold = true },
  CurSearch     = { link = "IncSearch" },
  Substitute    = { fg = c.bg, bg = c.peach },
  MatchParen    = { fg = c.main, bg = c.bg_vis, bold = true },
  Pmenu         = { fg = c.text_dim, bg = c.bg_dark },
  PmenuSel      = { fg = c.bg, bg = c.main, bold = true },
  PmenuSbar     = { bg = c.bg_dark },
  PmenuThumb    = { bg = c.border },
  PmenuKind     = { fg = c.cyan, bg = c.bg_dark },
  PmenuExtra    = { fg = c.sub, bg = c.bg_dark },
  StatusLine    = { fg = c.sub_lt, bg = c.bg_dark },
  StatusLineNC  = { fg = c.sub, bg = c.bg_dark },
  TabLine       = { fg = c.sub, bg = c.bg_dark },
  TabLineFill   = { bg = c.bg_dark },
  TabLineSel    = { fg = c.main, bg = c.bg, bold = true },
  WinBar        = { fg = c.sub_lt, bg = c.none },
  WinBarNC      = { fg = c.sub, bg = c.none },
  Title         = { fg = c.main, bold = true },
  Directory     = { fg = c.cyan },
  ModeMsg       = { fg = c.main, bold = true },
  MoreMsg       = { fg = c.main },
  Question      = { fg = c.main },
  ErrorMsg      = { fg = c.red, bold = true },
  WarningMsg    = { fg = c.yellow },
  WildMenu      = { link = "PmenuSel" },
  QuickFixLine  = { bg = c.bg_vis, bold = true },
  SpellBad      = { sp = c.red, undercurl = true },
  SpellCap      = { sp = c.yellow, undercurl = true },
  SpellRare     = { sp = c.lilac, undercurl = true },
  SpellLocal    = { sp = c.cyan, undercurl = true },
  Conceal       = { fg = c.sub },
  DiffAdd       = { bg = "#24403a" },
  DiffChange    = { bg = "#2a3444" },
  DiffDelete    = { fg = "#7a3a40", bg = "#3a2a30" },
  DiffText      = { bg = "#35507a" },
  Added         = { fg = c.main },
  Changed       = { fg = c.blue },
  Removed       = { fg = c.red },
}

-- Syntax (legacy) -------------------------------------------------------------
local syntax = {
  Comment       = { fg = c.sub, italic = true },
  Constant      = { fg = c.peach },
  String        = { fg = c.amber },
  Character     = { fg = c.amber },
  Number        = { fg = c.peach },
  Boolean       = { fg = c.peach, bold = true },
  Float         = { fg = c.peach },
  Identifier    = { fg = c.text },
  Function      = { fg = c.mint, bold = true },
  Statement     = { fg = c.main },
  Conditional   = { fg = c.main },
  Repeat        = { fg = c.main },
  Label         = { fg = c.main },
  Operator      = { fg = c.sub_lt },
  Keyword       = { fg = c.main },
  Exception     = { fg = c.red },
  PreProc       = { fg = c.lilac },
  Include       = { fg = c.main },
  Define        = { fg = c.lilac },
  Macro         = { fg = c.lilac },
  PreCondit     = { fg = c.lilac },
  Type          = { fg = c.cyan },
  StorageClass  = { fg = c.main },
  Structure     = { fg = c.cyan },
  Typedef       = { fg = c.cyan },
  Special       = { fg = c.lilac },
  SpecialChar   = { fg = c.peach },
  Tag           = { fg = c.main },
  Delimiter     = { fg = c.sub_lt },
  SpecialComment= { fg = c.sub_lt, italic = true },
  Debug         = { fg = c.red },
  Underlined    = { underline = true },
  Error         = { fg = c.red },
  Todo          = { fg = c.bg, bg = c.amber, bold = true },
}

-- Treesitter ------------------------------------------------------------------
local ts = {
  ["@comment"]                = { link = "Comment" },
  ["@comment.documentation"]  = { fg = c.sub_lt, italic = true },
  ["@comment.todo"]           = { link = "Todo" },
  ["@comment.error"]          = { fg = c.bg, bg = c.red, bold = true },
  ["@comment.warning"]        = { fg = c.bg, bg = c.yellow, bold = true },
  ["@comment.note"]           = { fg = c.bg, bg = c.blue, bold = true },

  ["@variable"]               = { fg = c.text },
  ["@variable.builtin"]       = { fg = c.lilac, italic = true },   -- self
  ["@variable.parameter"]     = { fg = c.text_dim, italic = true },
  ["@variable.member"]        = { fg = c.text_dim },               -- struct fields
  ["@property"]               = { fg = c.text_dim },

  ["@constant"]               = { fg = c.peach },
  ["@constant.builtin"]       = { fg = c.peach, bold = true },
  ["@constant.macro"]         = { fg = c.lilac },

  ["@module"]                 = { fg = c.text_dim },               -- std::, fs::
  ["@label"]                  = { fg = c.lilac },                  -- 'lifetimes / labels

  ["@string"]                 = { link = "String" },
  ["@string.escape"]          = { fg = c.peach },
  ["@string.regexp"]          = { fg = c.peach },
  ["@string.special"]         = { fg = c.peach },
  ["@character"]              = { link = "Character" },
  ["@number"]                 = { link = "Number" },
  ["@number.float"]           = { link = "Float" },
  ["@boolean"]                = { link = "Boolean" },

  ["@type"]                   = { fg = c.cyan },
  ["@type.builtin"]           = { fg = c.cyan, italic = true },    -- u8, usize, i32
  ["@type.definition"]        = { fg = c.cyan, bold = true },
  ["@attribute"]              = { fg = c.lilac },                  -- #[derive(..)]

  ["@function"]               = { fg = c.mint, bold = true },
  ["@function.call"]          = { fg = c.mint },
  ["@function.builtin"]       = { fg = c.mint, italic = true },
  ["@function.macro"]         = { fg = c.lilac, bold = true },     -- println!
  ["@function.method"]        = { fg = c.mint, bold = true },
  ["@function.method.call"]   = { fg = c.mint },
  ["@constructor"]            = { fg = c.cyan },

  ["@keyword"]                = { fg = c.main },
  ["@keyword.function"]       = { fg = c.main, bold = true },      -- fn
  ["@keyword.return"]         = { fg = c.main, bold = true },
  ["@keyword.operator"]       = { fg = c.main },                   -- as, in
  ["@keyword.import"]         = { fg = c.main },
  ["@keyword.modifier"]       = { fg = c.main, italic = true },    -- mut, const
  ["@keyword.exception"]      = { fg = c.red },
  ["@keyword.conditional"]    = { fg = c.main },
  ["@keyword.repeat"]         = { fg = c.main },

  ["@operator"]               = { fg = c.sub_lt },
  ["@punctuation"]            = { fg = c.sub_lt },
  ["@punctuation.delimiter"]  = { fg = c.sub_lt },
  ["@punctuation.bracket"]    = { fg = c.sub_lt },
  ["@punctuation.special"]    = { fg = c.lilac },

  ["@tag"]                    = { fg = c.main },
  ["@tag.attribute"]          = { fg = c.text_dim, italic = true },
  ["@tag.delimiter"]          = { fg = c.sub_lt },

  ["@markup.heading"]         = { fg = c.main, bold = true },
  ["@markup.strong"]          = { bold = true },
  ["@markup.italic"]          = { italic = true },
  ["@markup.strikethrough"]   = { strikethrough = true },
  ["@markup.link"]            = { fg = c.cyan, underline = true },
  ["@markup.link.url"]        = { fg = c.cyan, underline = true },
  ["@markup.raw"]             = { fg = c.amber },
  ["@markup.list"]            = { fg = c.main },
  ["@markup.quote"]           = { fg = c.sub_lt, italic = true },

  ["@diff.plus"]              = { fg = c.main },
  ["@diff.minus"]             = { fg = c.red },
  ["@diff.delta"]             = { fg = c.blue },
}

-- LSP semantic tokens (rust-analyzer overrides treesitter, so mirror it) ------
local lsp = {
  ["@lsp.type.namespace"]     = { link = "@module" },
  ["@lsp.type.type"]          = { link = "@type" },
  ["@lsp.type.struct"]        = { link = "@type" },
  ["@lsp.type.enum"]          = { link = "@type" },
  ["@lsp.type.interface"]     = { fg = c.cyan, italic = true },    -- traits
  ["@lsp.type.typeParameter"] = { fg = c.cyan, italic = true },
  ["@lsp.type.builtinType"]   = { link = "@type.builtin" },
  ["@lsp.type.enumMember"]    = { fg = c.peach },
  ["@lsp.type.parameter"]     = { link = "@variable.parameter" },
  ["@lsp.type.variable"]      = {},                                -- let treesitter decide
  ["@lsp.type.property"]      = { link = "@property" },
  ["@lsp.type.function"]      = { link = "@function" },
  ["@lsp.type.method"]        = { link = "@function.method" },
  ["@lsp.type.macro"]         = { link = "@function.macro" },
  ["@lsp.type.decorator"]     = { link = "@attribute" },
  ["@lsp.type.lifetime"]      = { fg = c.lilac, italic = true },
  ["@lsp.type.selfKeyword"]   = { link = "@variable.builtin" },
  ["@lsp.type.keyword"]       = { link = "@keyword" },
  ["@lsp.type.comment"]       = {},
  ["@lsp.mod.mutable"]        = { underline = true, sp = c.sub },  -- subtle `mut` marker
  ["@lsp.typemod.variable.constant"] = { link = "@constant" },
  ["@lsp.typemod.function.call"]     = { link = "@function.call" },
  ["@lsp.typemod.method.call"]       = { link = "@function.method.call" },
  LspReferenceText            = { bg = c.bg_vis },
  LspReferenceRead            = { bg = c.bg_vis },
  LspReferenceWrite           = { bg = c.bg_vis, underline = true },
  LspInlayHint                = { fg = c.sub, bg = c.bg_hl, italic = true },
  LspSignatureActiveParameter = { fg = c.main, bold = true },
  LspCodeLens                 = { fg = c.sub, italic = true },
}

-- Diagnostics -----------------------------------------------------------------
local diag = {
  DiagnosticError           = { fg = c.red },
  DiagnosticWarn            = { fg = c.yellow },
  DiagnosticInfo            = { fg = c.blue },
  DiagnosticHint            = { fg = c.main },
  DiagnosticOk              = { fg = c.main },
  DiagnosticVirtualTextError= { fg = c.red, bg = "#352a32" },
  DiagnosticVirtualTextWarn = { fg = c.yellow, bg = "#35332c" },
  DiagnosticVirtualTextInfo = { fg = c.blue, bg = "#2a3142" },
  DiagnosticVirtualTextHint = { fg = c.main, bg = "#253836" },
  DiagnosticUnderlineError  = { sp = c.red, undercurl = true },
  DiagnosticUnderlineWarn   = { sp = c.yellow, undercurl = true },
  DiagnosticUnderlineInfo   = { sp = c.blue, undercurl = true },
  DiagnosticUnderlineHint   = { sp = c.main, undercurl = true },
  DiagnosticUnnecessary     = { fg = c.sub, italic = true },
  DiagnosticDeprecated      = { strikethrough = true, sp = c.sub },
}

-- Plugins ---------------------------------------------------------------------
local plugins = {
  -- gitsigns
  GitSignsAdd               = { fg = c.main },
  GitSignsChange            = { fg = c.blue },
  GitSignsDelete            = { fg = c.red },
  -- telescope
  TelescopeNormal           = { link = "NormalFloat" },
  TelescopeBorder           = { link = "FloatBorder" },
  TelescopeTitle            = { link = "FloatTitle" },
  TelescopeSelection        = { bg = c.bg_hl, bold = true },
  TelescopeSelectionCaret   = { fg = c.main, bg = c.bg_hl },
  TelescopeMatching         = { fg = c.main, bold = true },
  TelescopePromptPrefix     = { fg = c.main },
  -- fzf-lua / snacks picker
  FzfLuaBorder              = { link = "FloatBorder" },
  SnacksPickerMatch         = { fg = c.main, bold = true },
  -- nvim-cmp / blink.cmp
  CmpItemAbbrMatch          = { fg = c.main, bold = true },
  CmpItemAbbrMatchFuzzy     = { fg = c.main },
  CmpItemKind               = { fg = c.cyan },
  CmpItemMenu               = { fg = c.sub },
  BlinkCmpLabelMatch        = { fg = c.main, bold = true },
  BlinkCmpMenu              = { link = "Pmenu" },
  BlinkCmpMenuBorder        = { link = "FloatBorder" },
  BlinkCmpMenuSelection     = { bg = c.bg_vis, bold = true },
  BlinkCmpKind              = { fg = c.cyan },
  -- indent guides
  IblIndent                 = { fg = c.bg_hl },
  IblScope                  = { fg = c.sub_dim },
  MiniIndentscopeSymbol     = { fg = c.sub_dim },
  -- mini.statusline
  MiniStatuslineModeNormal  = { fg = c.bg, bg = c.main, bold = true },
  MiniStatuslineModeInsert  = { fg = c.bg, bg = c.amber, bold = true },
  MiniStatuslineModeVisual  = { fg = c.bg, bg = c.lilac, bold = true },
  MiniStatuslineModeReplace = { fg = c.bg, bg = c.red, bold = true },
  MiniStatuslineModeCommand = { fg = c.bg, bg = c.cyan, bold = true },
  MiniStatuslineModeOther   = { fg = c.bg, bg = c.sub_lt, bold = true },
  MiniStatuslineDevinfo     = { fg = c.sub_lt, bg = c.bg_hl },
  MiniStatuslineFilename    = { fg = c.sub_lt, bg = c.bg_dark },
  MiniStatuslineFileinfo    = { fg = c.sub_lt, bg = c.bg_hl },
  MiniStatuslineInactive    = { fg = c.sub, bg = c.bg_dark },
  -- which-key / noice / notify
  WhichKey                  = { fg = c.main },
  WhichKeyGroup             = { fg = c.cyan },
  WhichKeyDesc              = { fg = c.text_dim },
  WhichKeySeparator         = { fg = c.sub },
  NoiceCmdlineIcon          = { fg = c.main },
  NoiceCmdlinePopupBorder   = { link = "FloatBorder" },
  -- neo-tree / nvim-tree / oil
  NeoTreeNormal             = { fg = c.text_dim, bg = c.bg_dark },
  NeoTreeNormalNC           = { fg = c.text_dim, bg = c.bg_dark },
  NeoTreeDirectoryIcon      = { fg = c.cyan },
  NeoTreeGitModified        = { fg = c.blue },
  NeoTreeGitAdded           = { fg = c.main },
  NvimTreeNormal            = { fg = c.text_dim, bg = c.bg_dark },
  NvimTreeFolderIcon        = { fg = c.cyan },
  OilDir                    = { fg = c.cyan, bold = true },
  -- flash / leap
  FlashLabel                = { fg = c.bg, bg = c.main, bold = true },
  FlashMatch                = { fg = c.amber },
  FlashBackdrop             = { fg = c.sub },
}

for _, tbl in ipairs({ ui, syntax, ts, lsp, diag, plugins }) do
  for group, opts in pairs(tbl) do hl(group, opts) end
end

-- :terminal colours ----------------------------------------------------------
local term = {
  c.bg_dark, c.red, c.main, c.amber, c.blue, c.lilac, c.cyan, c.text_dim,
  c.sub,     "#ff8a8a", "#7dffc6", c.yellow, "#9dc0ff", "#d0c2ff", "#9ee0ee", c.text,
}
for i, col in ipairs(term) do vim.g["terminal_color_" .. (i - 1)] = col end
