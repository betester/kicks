-- monkeycode.lua
-- Custom colorscheme: Monkeytype dark charcoal + mint-green anchor
--
-- Palette approach: ANALOGOUS + COOL TEMPERATURE
-- Inspired by interior/fashion color theory — specifically the rule that
-- colors in the same outfit must share a color temperature to feel cohesive.
-- All accents are pulled toward the cool (blue-green) side of the wheel,
-- anchored by the Monkeytype mint. Warm tones only appear for errors/warnings
-- where semantic contrast is intentional (warm vs. cool = alert signal).
--
-- The 60-30-10 rule mapped to code:
--   60% → neutral dark bg + muted fg (the "walls" of the room)
--   30% → mint strings + sky functions (the dominant accent furniture)
--   10% → violet keywords + teal types (the accent cushions/art)
--
-- Syntax roles:
--   Keywords  (if/for/return)  → violet-blue   — analogous, cool side of purple
--   Functions                  → sky blue       — neighbor of mint on wheel
--   Types / Classes            → soft teal      — between mint and blue
--   Strings                    → mint green     — the anchor, Monkeytype identity
--   Numbers / Booleans         → cool lavender  — cool purple, not warm peach
--   Variables                  → neutral fg     — prose, don't compete
--   Operators / Punctuation    → muted          — structural only
--   Comments                   → blue-shifted gray — cool, not brown
--   Errors/Warnings            → red/amber      — intentional warm contrast signal

vim.cmd 'highlight clear'
if vim.fn.exists 'syntax_on' then
  vim.cmd 'syntax reset'
end
vim.g.colors_name = 'monkeycode'
vim.o.background = 'dark'

local hi = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- ── Palette ──────────────────────────────────────────────────────────────────
local c = {
  -- Backgrounds — cool near-black with a faint blue-green tint (not pure grey)
  -- Tinting backgrounds toward the anchor hue is the key interior design trick:
  -- it makes accent colors feel like they belong rather than sitting on top.
  bg0        = '#0c0e0f', -- outermost / terminal bg (faint teal tint)
  bg1        = '#131518', -- editor background
  bg2        = '#1a1d21', -- cursorline / sidebars
  bg3        = '#21252d', -- floats / popups
  bg4        = '#2c3240', -- visual selection (blue-tinted, harmonious)

  -- Foregrounds — cool-tinted, pushed brighter for readability
  fg0        = '#edf2fb', -- bright text
  fg1        = '#c8d0e0', -- normal text  (+15% brightness vs before)
  fg2        = '#6e7a8a', -- muted / comments
  fg3        = '#424c5a', -- very muted / line numbers

  -- ── MINT  →  anchor, strings, UI identity ──────────────────────────────────
  mint0      = '#79ffc6', -- cursor / search (full neon, UI only)
  mint1      = '#6ddcaa', -- strings — bumped up, clearly readable
  mint2      = '#44b082', -- string escapes, git add
  mint3      = '#267558', -- indent scope
  mint4      = '#0d3d28', -- diff add bg

  -- ── SKY BLUE  →  functions ─────────────────────────────────────────────────
  cyan0      = '#93cff5', -- function names — brighter sky
  cyan1      = '#6eb5e0', -- methods, builtins
  cyan2      = '#4a90c0', -- constructors

  -- ── VIOLET-BLUE  →  keywords ───────────────────────────────────────────────
  purple0    = '#b8c8ff', -- keywords — lighter, clearly readable on dark bg
  purple1    = '#95a5f0', -- keyword.function, storage
  purple2    = '#6e7ed4', -- preprocessor, imports

  -- ── SOFT TEAL  →  types ────────────────────────────────────────────────────
  teal0      = '#6ed4cc', -- types, classes — bumped up
  teal1      = '#4db8b0', -- attributes, qualifiers
  teal2      = '#2e8880', -- dim teal

  -- ── LAVENDER  →  numbers & booleans ───────────────────────────────────────
  lavender   = '#ccc5ff', -- numbers, booleans — lighter lavender
  lilac      = '#a89ee0', -- dim

  -- ── INTENTIONAL WARM CONTRAST  →  errors / warnings only ──────────────────
  red        = '#f07178', -- errors — slightly brighter
  amber      = '#e5b84e', -- warnings, TODO
  orange     = '#d49070', -- debug

  -- ── BLUE  →  info diagnostics ──────────────────────────────────────────────
  blue       = '#8abcff', -- info, links

  -- UI chrome
  border     = '#252a34',
  cursor_bg  = '#79ffc6',
  cursor_fg  = '#0c0e0f',
  none       = 'NONE',
}

-- ── Editor UI ────────────────────────────────────────────────────────────────
hi('Normal',          { fg = c.fg1,    bg = c.bg1 })
hi('NormalFloat',     { fg = c.fg1,    bg = c.bg3 })
hi('NormalNC',        { fg = c.fg2,    bg = c.bg1 })
hi('ColorColumn',     {               bg = c.bg2 })
hi('Conceal',         { fg = c.fg3 })
hi('Cursor',          { fg = c.cursor_fg, bg = c.cursor_bg })
hi('CursorIM',        { fg = c.cursor_fg, bg = c.cursor_bg })
hi('CursorLine',      {               bg = c.bg2 })
hi('CursorLineNr',    { fg = c.mint1,  bold = true })
hi('CursorColumn',    {               bg = c.bg2 })
hi('Directory',       { fg = c.mint1 })
hi('EndOfBuffer',     { fg = c.bg3 })
hi('ErrorMsg',        { fg = c.red,    bold = true })
hi('FloatBorder',     { fg = c.border, bg = c.bg3 })
hi('FloatTitle',      { fg = c.cyan0,  bg = c.bg3, bold = true })
hi('FoldColumn',      { fg = c.fg3 })
hi('Folded',          { fg = c.fg2,    bg = c.bg3 })
hi('IncSearch',       { fg = c.cursor_fg, bg = c.mint0, bold = true })
hi('LineNr',          { fg = c.fg3 })
hi('MatchParen',      { fg = c.mint0,  bg = c.bg4, bold = true, underline = true })
hi('ModeMsg',         { fg = c.mint1,  bold = true })
hi('MoreMsg',         { fg = c.cyan1 })
hi('MsgArea',         { fg = c.fg1 })
hi('NonText',         { fg = c.fg3 })
hi('Pmenu',           { fg = c.fg1,    bg = c.bg3 })
hi('PmenuSbar',       {               bg = c.bg2 })
hi('PmenuSel',        { fg = c.cursor_fg, bg = c.mint2, bold = true })
hi('PmenuThumb',      {               bg = c.mint3 })
hi('Question',        { fg = c.blue })
hi('QuickFixLine',    { fg = c.cyan0,  bold = true })
hi('Search',          { fg = c.bg0,    bg = c.mint2 })
hi('SignColumn',      { fg = c.fg3,    bg = c.none })
hi('SpecialKey',      { fg = c.mint3 })
hi('SpellBad',        { undercurl = true, sp = c.red })
hi('SpellCap',        { undercurl = true, sp = c.blue })
hi('SpellLocal',      { undercurl = true, sp = c.amber })
hi('SpellRare',       { undercurl = true, sp = c.purple1 })
hi('StatusLine',      { fg = c.fg1,    bg = c.bg2 })
hi('StatusLineNC',    { fg = c.fg3,    bg = c.bg2 })
hi('Substitute',      { fg = c.cursor_fg, bg = c.mint1 })
hi('TabLine',         { fg = c.fg2,    bg = c.bg2 })
hi('TabLineFill',     {               bg = c.bg0 })
hi('TabLineSel',      { fg = c.mint1,  bg = c.bg1, bold = true })
hi('Title',           { fg = c.cyan0,  bold = true })
hi('VertSplit',       { fg = c.border })
hi('WinSeparator',    { fg = c.border })
hi('Visual',          {               bg = c.bg4 })
hi('VisualNOS',       {               bg = c.bg4 })
hi('WarningMsg',      { fg = c.amber })
hi('Whitespace',      { fg = c.fg3 })
hi('WildMenu',        { fg = c.cursor_fg, bg = c.mint2 })
hi('WinBar',          { fg = c.fg2,    bg = c.bg1 })
hi('WinBarNC',        { fg = c.fg3,    bg = c.bg1 })

-- ── Syntax (legacy vim groups) ────────────────────────────────────────────────
--   keywords  → violet-blue (purple0)
--   functions → sky blue (cyan0)
--   types     → soft teal (teal0)
--   strings   → mint
--   numbers   → lavender
--   variables → neutral fg
hi('Comment',         { fg = c.fg2,      italic = true })
hi('Constant',        { fg = c.lavender })
hi('String',          { fg = c.mint1 })
hi('Character',       { fg = c.mint1 })
hi('Number',          { fg = c.lavender })
hi('Boolean',         { fg = c.lavender, bold = true })
hi('Float',           { fg = c.lavender })
hi('Identifier',      { fg = c.fg0 })
hi('Function',        { fg = c.cyan0,    bold = true })
hi('Statement',       { fg = c.purple0 })
hi('Conditional',     { fg = c.purple0,  bold = true })
hi('Repeat',          { fg = c.purple0,  bold = true })
hi('Label',           { fg = c.purple1 })
hi('Operator',        { fg = c.fg2 })
hi('Keyword',         { fg = c.purple0,  bold = true })
hi('Exception',       { fg = c.red })
hi('PreProc',         { fg = c.purple2 })
hi('Include',         { fg = c.purple2 })
hi('Define',          { fg = c.purple2 })
hi('Macro',           { fg = c.purple2 })
hi('PreCondit',       { fg = c.purple2 })
hi('Type',            { fg = c.teal0 })
hi('StorageClass',    { fg = c.purple1,  bold = true })
hi('Structure',       { fg = c.teal0 })
hi('Typedef',         { fg = c.teal0 })
hi('Special',         { fg = c.mint0 })
hi('SpecialChar',     { fg = c.mint2 })
hi('Tag',             { fg = c.cyan1 })
hi('Delimiter',       { fg = c.fg2 })
hi('SpecialComment',  { fg = c.fg2,      bold = true, italic = true })
hi('Debug',           { fg = c.orange })
hi('Underlined',      { underline = true })
hi('Ignore',          { fg = c.fg3 })
hi('Error',           { fg = c.red,      bold = true })
hi('Todo',            { fg = c.amber,    bold = true })

-- ── Treesitter ────────────────────────────────────────────────────────────────
hi('@variable',               { fg = c.fg0 })
hi('@variable.builtin',       { fg = c.purple1, italic = true })
hi('@variable.parameter',     { fg = c.fg1 })
hi('@variable.member',        { fg = c.fg1 })
hi('@constant',               { fg = c.lavender })
hi('@constant.builtin',       { fg = c.lavender, bold = true })
hi('@constant.macro',         { fg = c.purple2 })
hi('@module',                 { fg = c.teal0 })
hi('@label',                  { fg = c.purple1 })
hi('@string',                 { fg = c.mint1 })
hi('@string.escape',          { fg = c.mint0,    bold = true })
hi('@string.special',         { fg = c.mint0 })
hi('@character',              { fg = c.mint1 })
hi('@number',                 { fg = c.lavender })
hi('@float',                  { fg = c.lavender })
hi('@boolean',                { fg = c.lavender, bold = true })
hi('@function',               { fg = c.cyan0,   bold = true })
hi('@function.builtin',       { fg = c.cyan1 })
hi('@function.macro',         { fg = c.purple2 })
hi('@function.method',        { fg = c.cyan0 })
hi('@function.method.call',   { fg = c.cyan1 })
hi('@constructor',            { fg = c.cyan2 })
hi('@operator',               { fg = c.fg2 })
hi('@keyword',                { fg = c.purple0, bold = true })
hi('@keyword.function',       { fg = c.purple0, bold = true })
hi('@keyword.operator',       { fg = c.purple1 })
hi('@keyword.import',         { fg = c.purple2 })
hi('@keyword.return',         { fg = c.purple0, bold = true })
hi('@keyword.conditional',    { fg = c.purple0, bold = true })
hi('@keyword.repeat',         { fg = c.purple0, bold = true })
hi('@keyword.exception',      { fg = c.red })
hi('@keyword.coroutine',      { fg = c.purple1 })
hi('@type',                   { fg = c.teal0 })
hi('@type.builtin',           { fg = c.teal1,   italic = true })
hi('@type.qualifier',         { fg = c.purple1 })
hi('@type.definition',        { fg = c.teal0,   bold = true })
hi('@attribute',              { fg = c.teal1 })
hi('@property',               { fg = c.fg1 })
hi('@punctuation.bracket',    { fg = c.fg2 })
hi('@punctuation.delimiter',  { fg = c.fg2 })
hi('@punctuation.special',    { fg = c.mint3 })
hi('@comment',                { fg = c.fg2, italic = true })
hi('@comment.documentation',  { fg = c.fg2, italic = true })
hi('@comment.error',          { fg = c.red, italic = true, bold = true })
hi('@comment.warning',        { fg = c.amber,   italic = true, bold = true })
hi('@tag',                    { fg = c.cyan1 })
hi('@tag.attribute',          { fg = c.teal1 })
hi('@tag.delimiter',          { fg = c.fg2 })

-- ── LSP semantic tokens ───────────────────────────────────────────────────────
hi('@lsp.type.class',         { fg = c.teal0 })
hi('@lsp.type.decorator',     { fg = c.teal1 })
hi('@lsp.type.enum',          { fg = c.teal0 })
hi('@lsp.type.enumMember',    { fg = c.lavender })
hi('@lsp.type.function',      { fg = c.cyan0 })
hi('@lsp.type.interface',     { fg = c.teal0,   italic = true })
hi('@lsp.type.macro',         { fg = c.purple2 })
hi('@lsp.type.method',        { fg = c.cyan0 })
hi('@lsp.type.namespace',     { fg = c.teal0 })
hi('@lsp.type.parameter',     { fg = c.fg1 })
hi('@lsp.type.property',      { fg = c.fg1 })
hi('@lsp.type.struct',        { fg = c.teal0 })
hi('@lsp.type.type',          { fg = c.teal0 })
hi('@lsp.type.typeParameter', { fg = c.teal1,   italic = true })
hi('@lsp.type.variable',      { fg = c.fg0 })
hi('@lsp.type.keyword',       { fg = c.purple0, bold = true })
hi('@lsp.type.string',        { fg = c.mint1 })

-- ── Diagnostics ───────────────────────────────────────────────────────────────
hi('DiagnosticError',            { fg = c.red })
hi('DiagnosticWarn',             { fg = c.amber })
hi('DiagnosticInfo',             { fg = c.blue })
hi('DiagnosticHint',             { fg = c.mint1 })
hi('DiagnosticOk',               { fg = c.mint2 })
hi('DiagnosticUnderlineError',   { undercurl = true, sp = c.red })
hi('DiagnosticUnderlineWarn',    { undercurl = true, sp = c.amber })
hi('DiagnosticUnderlineInfo',    { undercurl = true, sp = c.blue })
hi('DiagnosticUnderlineHint',    { undercurl = true, sp = c.mint1 })
hi('DiagnosticVirtualTextError', { fg = c.red,   bg = c.bg2, italic = true })
hi('DiagnosticVirtualTextWarn',  { fg = c.amber, bg = c.bg2, italic = true })
hi('DiagnosticVirtualTextInfo',  { fg = c.blue,  bg = c.bg2, italic = true })
hi('DiagnosticVirtualTextHint',  { fg = c.mint1, bg = c.bg2, italic = true })
hi('DiagnosticSignError',        { fg = c.red })
hi('DiagnosticSignWarn',         { fg = c.amber })
hi('DiagnosticSignInfo',         { fg = c.blue })
hi('DiagnosticSignHint',         { fg = c.mint1 })

-- ── Gitsigns / Diff ───────────────────────────────────────────────────────────
hi('DiffAdd',           { fg = c.mint2,   bg = c.mint4 })
hi('DiffChange',        { fg = c.amber,  bg = '#2a1e0a' })
hi('DiffDelete',        { fg = c.red,    bg = '#2a0f12' })
hi('DiffText',          { fg = c.fg0,    bg = '#362510', bold = true })
hi('GitSignsAdd',       { fg = c.mint2 })
hi('GitSignsChange',    { fg = c.amber })
hi('GitSignsDelete',    { fg = c.red })

-- ── Telescope ────────────────────────────────────────────────────────────────
hi('TelescopeBorder',         { fg = c.border,     bg = c.bg3 })
hi('TelescopeNormal',         { fg = c.fg1,        bg = c.bg3 })
hi('TelescopePromptBorder',   { fg = c.mint3,      bg = c.bg2 })
hi('TelescopePromptNormal',   { fg = c.fg0,        bg = c.bg2 })
hi('TelescopePromptPrefix',   { fg = c.mint1,      bg = c.bg2 })
hi('TelescopePromptTitle',    { fg = c.cursor_fg,  bg = c.mint2,   bold = true })
hi('TelescopeResultsBorder',  { fg = c.border,     bg = c.bg3 })
hi('TelescopeResultsNormal',  { fg = c.fg1,        bg = c.bg3 })
hi('TelescopeResultsTitle',   { fg = c.fg3,        bg = c.bg3 })
hi('TelescopePreviewBorder',  { fg = c.border,     bg = c.bg3 })
hi('TelescopePreviewNormal',  { fg = c.fg1,        bg = c.bg3 })
hi('TelescopePreviewTitle',   { fg = c.cursor_fg,  bg = c.mint3,   bold = true })
hi('TelescopeSelection',      { fg = c.mint0,      bg = c.bg4,     bold = true })
hi('TelescopeSelectionCaret', { fg = c.mint1,      bg = c.bg4 })
hi('TelescopeMatching',       { fg = c.mint0,      bold = true })

-- ── Which-key ────────────────────────────────────────────────────────────────
hi('WhichKey',          { fg = c.cyan0 })
hi('WhichKeyGroup',     { fg = c.teal0,   bold = true })
hi('WhichKeyDesc',      { fg = c.fg1 })
hi('WhichKeySeparator', { fg = c.fg3 })
hi('WhichKeyBorder',    { fg = c.border,  bg = c.bg3 })
hi('WhichKeyFloat',     {                bg = c.bg3 })

-- ── nvim-cmp ─────────────────────────────────────────────────────────────────
hi('CmpItemAbbr',           { fg = c.fg1 })
hi('CmpItemAbbrDeprecated', { fg = c.fg3, strikethrough = true })
hi('CmpItemAbbrMatch',      { fg = c.mint0,   bold = true })
hi('CmpItemAbbrMatchFuzzy', { fg = c.cyan0,   bold = true })
hi('CmpItemKind',           { fg = c.teal0 })
hi('CmpItemMenu',           { fg = c.fg3,     italic = true })

-- ── Mini.statusline ───────────────────────────────────────────────────────────
-- Normal mode pill uses mint — the one place it "owns" the UI
hi('MiniStatuslineModeNormal',  { fg = c.cursor_fg, bg = c.mint1,   bold = true })
hi('MiniStatuslineModeInsert',  { fg = c.cursor_fg, bg = c.cyan1,   bold = true })
hi('MiniStatuslineModeVisual',  { fg = c.cursor_fg, bg = c.purple1, bold = true })
hi('MiniStatuslineModeReplace', { fg = c.cursor_fg, bg = c.red,     bold = true })
hi('MiniStatuslineModeCommand', { fg = c.cursor_fg, bg = c.amber,   bold = true })
hi('MiniStatuslineModeOther',   { fg = c.cursor_fg, bg = c.mint3,   bold = true })
hi('MiniStatuslineDevinfo',     { fg = c.fg2,       bg = c.bg2 })
hi('MiniStatuslineFilename',    { fg = c.fg1,       bg = c.bg2 })
hi('MiniStatuslineFileinfo',    { fg = c.fg2,       bg = c.bg2 })
hi('MiniStatuslineInactive',    { fg = c.fg3,       bg = c.bg2 })

-- ── Todo-comments ─────────────────────────────────────────────────────────────
hi('TodoFgTODO',  { fg = c.amber })
hi('TodoFgFIX',   { fg = c.red })
hi('TodoFgNOTE',  { fg = c.blue })
hi('TodoFgHACK',  { fg = c.orange })
hi('TodoFgWARN',  { fg = c.amber })
hi('TodoBgTODO',  { fg = c.bg0, bg = c.amber,  bold = true })
hi('TodoBgFIX',   { fg = c.bg0, bg = c.red,    bold = true })
hi('TodoBgNOTE',  { fg = c.bg0, bg = c.blue,   bold = true })
hi('TodoBgHACK',  { fg = c.bg0, bg = c.orange, bold = true })
hi('TodoBgWARN',  { fg = c.bg0, bg = c.amber,  bold = true })

-- ── Fidget ────────────────────────────────────────────────────────────────────
hi('FidgetTitle',  { fg = c.cyan0 })
hi('FidgetTask',   { fg = c.fg2 })

-- ── Indent guides ─────────────────────────────────────────────────────────────
hi('IblIndent',    { fg = c.bg3 })
hi('IblScope',     { fg = c.mint3 })
