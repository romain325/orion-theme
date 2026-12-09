local M = {}

local ui_groups = function(c)
  -- nil bg = transparent: the terminal (herdr) background shows through.
  local editor_bg = not c.transparent and c.bg or nil
  return {
    Normal = { fg = c.fg, bg = editor_bg },
    NormalNC = { link = 'Normal' },
    NormalFloat = { fg = c.fg, bg = c.bg_alt },
    FloatBorder = { fg = c.border, bg = c.bg_alt },
    FloatTitle = { fg = c.accent, bg = c.bg_alt, bold = true },
    Cursor = { fg = c.bg, bg = c.accent },
    CursorLine = { bg = c.bg_alt },
    CursorColumn = { link = 'CursorLine' },
    ColorColumn = { bg = c.bg_alt },
    LineNr = { fg = c.border },
    CursorLineNr = { fg = c.accent, bold = true },
    SignColumn = { bg = editor_bg },
    FoldColumn = { fg = c.border, bg = editor_bg },
    Folded = { fg = c.muted, bg = c.bg_alt },
    WinSeparator = { fg = c.border },
    VertSplit = { link = 'WinSeparator' },
    StatusLine = { fg = c.fg, bg = c.surface },
    StatusLineNC = { fg = c.dim, bg = c.bg_alt },
    TabLine = { fg = c.dim, bg = c.bg_alt },
    TabLineFill = { bg = c.bg_alt },
    TabLineSel = { fg = c.fg, bg = editor_bg, bold = true },
    WinBar = { fg = c.muted },
    WinBarNC = { fg = c.dim },
    Pmenu = { fg = c.fg, bg = c.bg_alt },
    PmenuSel = { fg = c.fg, bg = c.selection, bold = true },
    PmenuSbar = { bg = c.surface },
    PmenuThumb = { bg = c.border },
    Visual = { bg = c.selection },
    Search = { fg = c.fg, bg = c.search },
    IncSearch = { fg = c.bg, bg = c.accent },
    CurSearch = { link = 'IncSearch' },
    Substitute = { fg = c.bg, bg = c.warning },
    MatchParen = { fg = c.accent, bold = true, underline = true },
    NonText = { fg = c.surface },
    Whitespace = { fg = c.surface },
    SpecialKey = { fg = c.surface },
    EndOfBuffer = { fg = c.bg },
    Directory = { fg = c.accent_alt },
    Title = { fg = c.accent, bold = true },
    Question = { fg = c.info },
    MoreMsg = { fg = c.info },
    ModeMsg = { fg = c.muted, bold = true },
    ErrorMsg = { fg = c.error },
    WarningMsg = { fg = c.warning },
    WildMenu = { link = 'PmenuSel' },
    QuickFixLine = { bg = c.surface },
    SpellBad = { sp = c.error, undercurl = true },
    SpellCap = { sp = c.warning, undercurl = true },
    SpellLocal = { sp = c.info, undercurl = true },
    SpellRare = { sp = c.accent, undercurl = true },
  }
end

local syntax_groups = function(c)
  return {
    Comment = { fg = c.comment, italic = true },
    Constant = { fg = c.constant },
    String = { fg = c.string },
    Character = { fg = c.string },
    Number = { fg = c.constant },
    Boolean = { fg = c.constant },
    Float = { fg = c.constant },
    Identifier = { fg = c.fg },
    Function = { fg = c.func },
    Statement = { fg = c.keyword },
    Keyword = { fg = c.keyword },
    Conditional = { fg = c.keyword },
    Repeat = { fg = c.keyword },
    Exception = { fg = c.keyword },
    Label = { fg = c.keyword },
    Operator = { fg = c.operator },
    PreProc = { fg = c.keyword },
    Include = { fg = c.keyword },
    Type = { fg = c.type },
    StorageClass = { fg = c.keyword },
    Structure = { fg = c.type },
    Special = { fg = c.escape },
    SpecialChar = { fg = c.escape },
    Tag = { fg = c.keyword },
    Delimiter = { fg = c.punctuation },
    Underlined = { fg = c.accent_alt, underline = true },
    Error = { fg = c.error },
    Todo = { fg = c.bg, bg = c.warning, bold = true },
    Added = { fg = c.success },
    Removed = { fg = c.error },
    Changed = { fg = c.warning },
  }
end

-- Most @captures link to the legacy groups above by default; only the ones the bat port colors differently.
local treesitter_groups = function(c)
  return {
    ['@variable'] = { fg = c.fg },
    ['@variable.parameter'] = { fg = c.parameter, italic = true },
    ['@variable.builtin'] = { fg = c.builtin, italic = true },
    ['@variable.member'] = { fg = c.fg },
    ['@property'] = { fg = c.property },
    ['@constructor'] = { fg = c.type },
    ['@module'] = { fg = c.type },
    ['@string.escape'] = { fg = c.escape },
    ['@string.regexp'] = { fg = c.escape },
    ['@punctuation'] = { fg = c.punctuation },
    ['@tag'] = { fg = c.keyword },
    ['@tag.attribute'] = { fg = c.property },
    ['@tag.delimiter'] = { fg = c.punctuation },
    ['@markup.heading'] = { fg = c.accent, bold = true },
    ['@markup.strong'] = { bold = true },
    ['@markup.italic'] = { italic = true },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.link'] = { fg = c.accent_alt },
    ['@markup.link.url'] = { fg = c.accent_alt, underline = true },
    ['@markup.raw'] = { fg = c.escape },
    ['@markup.list'] = { fg = c.accent },
    ['@markup.quote'] = { fg = c.muted, italic = true },
    ['@lsp.type.parameter'] = { link = '@variable.parameter' },
    ['@lsp.type.property'] = { link = '@property' },
  }
end

local diagnostic_groups = function(c)
  local groups = {}
  for name, color in pairs({ Error = c.error, Warn = c.warning, Info = c.info, Hint = c.dim, Ok = c.success }) do
    groups['Diagnostic' .. name] = { fg = color }
    groups['DiagnosticUnderline' .. name] = { sp = color, undercurl = true }
    groups['DiagnosticVirtualText' .. name] = { fg = color, italic = true }
  end
  groups.DiagnosticUnnecessary = { fg = c.dim }
  groups.LspReferenceText = { bg = c.surface }
  groups.LspReferenceRead = { bg = c.surface }
  groups.LspReferenceWrite = { bg = c.surface, underline = true }
  groups.LspInlayHint = { fg = c.dim, italic = true }
  return groups
end

local diff_groups = function(c)
  return {
    DiffAdd = { bg = c.diff_add },
    DiffDelete = { fg = c.error, bg = c.diff_delete },
    DiffChange = { bg = c.diff_change },
    DiffText = { bg = c.diff_text },
    diffAdded = { link = 'Added' },
    diffRemoved = { link = 'Removed' },
    diffChanged = { link = 'Changed' },
    GitSignsAdd = { fg = c.success },
    GitSignsChange = { fg = c.warning },
    GitSignsDelete = { fg = c.error },
  }
end

local set_terminal_colors = function(ansi)
  for i, color in ipairs(ansi) do
    vim.g['terminal_color_' .. (i - 1)] = color
  end
end

M.load = function(name)
  local c = require('orion.palettes')[name]
  vim.cmd('highlight clear')
  vim.o.termguicolors = true
  vim.o.background = c.background
  vim.g.colors_name = name
  for _, groups in ipairs({ ui_groups(c), syntax_groups(c), treesitter_groups(c), diagnostic_groups(c), diff_groups(c) }) do
    for group, spec in pairs(groups) do
      vim.api.nvim_set_hl(0, group, spec)
    end
  end
  set_terminal_colors(c.ansi)
end

return M
