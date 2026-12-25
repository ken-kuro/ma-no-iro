-- Ma no Iro for Neovim: highlight groups, by role (SPEC section 6).
--
-- This file names tokens only. Colours come from palette.lua, which is
-- generated from palette.json; there is no hex value here.

---@param tokens table<string, string> one flavor's tokens
---@return table<string, vim.api.keyset.highlight>
return function(tokens)
  -- `function` is a reserved word in Lua, so the token is read as c.func.
  -- A token that palette.lua does not hold is an error, never a silent nil.
  local c = setmetatable({ func = tokens["function"] }, {
    __index = function(_, name)
      return tokens[name] or error(("ma-no-iro: unknown token %q"):format(name))
    end,
  })
  local g = {}

  -- ── 6.4 Editor interface ────────────────────────────────────────────────
  g.Normal = { fg = c.text, bg = c.base }
  g.NormalNC = { fg = c.text, bg = c.base }
  g.NormalFloat = { fg = c.text, bg = c.surface }
  g.FloatBorder = { fg = c.overlay, bg = c.surface }
  g.FloatTitle = { fg = c.home, bg = c.surface, bold = true }
  g.FloatFooter = { fg = c.muted, bg = c.surface }

  g.Cursor = { fg = c.cursor_text, bg = c.seed }
  g.lCursor = { link = "Cursor" }
  g.CursorIM = { link = "Cursor" }
  g.TermCursor = { link = "Cursor" }

  g.CursorLine = { bg = c.hl_low }
  g.CursorColumn = { bg = c.hl_low }
  g.ColorColumn = { bg = c.hl_low }
  g.LineNr = { fg = c.muted }
  g.CursorLineNr = { fg = c.home }
  g.SignColumn = { fg = c.muted, bg = c.base }
  g.FoldColumn = { fg = c.muted, bg = c.base }
  g.Folded = { fg = c.muted, bg = c.hl_low }
  g.CursorLineSign = { link = "SignColumn" }
  g.CursorLineFold = { link = "FoldColumn" }

  g.Visual = { bg = c.hl_high }
  g.VisualNOS = { bg = c.hl_med }
  g.Search = { bg = c.search }
  -- Neovim cannot draw a border on a match, so the current match is a seed
  -- background with base text (SPEC 6.9).
  g.CurSearch = { fg = c.base, bg = c.seed }
  g.IncSearch = { link = "CurSearch" }
  g.Substitute = { link = "CurSearch" }
  -- No border here either: the home colour, bold, on a grey step.
  g.MatchParen = { fg = c.home, bg = c.hl_med, bold = true }

  g.WinSeparator = { fg = c.overlay }
  g.VertSplit = { link = "WinSeparator" }
  g.StatusLine = { fg = c.subtle, bg = c.mantle }
  g.StatusLineNC = { fg = c.muted, bg = c.mantle }
  g.StatusLineTerm = { link = "StatusLine" }
  g.StatusLineTermNC = { link = "StatusLineNC" }
  g.TabLine = { fg = c.muted, bg = c.mantle }
  g.TabLineSel = { fg = c.text, bg = c.base }
  g.TabLineFill = { bg = c.mantle }
  g.WinBar = { fg = c.subtle, bg = c.base }
  g.WinBarNC = { fg = c.muted, bg = c.base }

  g.Pmenu = { fg = c.text, bg = c.surface }
  g.PmenuSel = { fg = c.text, bg = c.hl_high }
  g.PmenuKind = { fg = c.subtle, bg = c.surface }
  g.PmenuKindSel = { fg = c.subtle, bg = c.hl_high }
  g.PmenuExtra = { fg = c.muted, bg = c.surface }
  g.PmenuExtraSel = { fg = c.muted, bg = c.hl_high }
  g.PmenuSbar = { bg = c.surface }
  g.PmenuThumb = { bg = c.dim }
  g.PmenuMatch = { fg = c.home, bold = true }
  g.PmenuMatchSel = { fg = c.home, bold = true }
  g.WildMenu = { fg = c.text, bg = c.hl_high }
  g.QuickFixLine = { bg = c.hl_high }

  g.NonText = { fg = c.dim }
  g.Whitespace = { fg = c.dim }
  g.SpecialKey = { fg = c.dim }
  g.EndOfBuffer = { fg = c.dim }
  g.Conceal = { fg = c.muted }
  g.Directory = { fg = c.blue }
  g.Title = { fg = c.keyword, bold = true }
  g.ModeMsg = { fg = c.text, bold = true }
  g.MsgArea = { fg = c.text }
  g.MsgSeparator = { fg = c.overlay }
  g.MoreMsg = { fg = c.blue }
  g.Question = { fg = c.blue }
  g.ErrorMsg = { fg = c.red }
  g.WarningMsg = { fg = c.yellow_text }

  g.SpellBad = { undercurl = true, sp = c.red }
  g.SpellCap = { undercurl = true, sp = c.yellow }
  g.SpellLocal = { undercurl = true, sp = c.cyan }
  g.SpellRare = { undercurl = true, sp = c.blue }

  -- ── 6.1 Syntax: the legacy groups ───────────────────────────────────────
  g.Comment = { fg = c.muted, italic = true }
  g.SpecialComment = { fg = c.subtle, italic = true }

  g.Constant = { fg = c.special }
  g.Number = { fg = c.special }
  g.Float = { fg = c.special }
  g.Boolean = { fg = c.special }
  g.String = { fg = c.string }
  g.Character = { fg = c.string }

  g.Identifier = { fg = c.text }
  g.Function = { fg = c.func }

  g.Statement = { fg = c.keyword }
  g.Conditional = { fg = c.keyword }
  g.Repeat = { fg = c.keyword }
  g.Label = { fg = c.keyword }
  g.Keyword = { fg = c.keyword }
  g.Exception = { fg = c.keyword }
  g.Operator = { fg = c.subtle }

  g.PreProc = { fg = c.keyword }
  g.Include = { fg = c.keyword }
  g.Define = { fg = c.keyword }
  g.PreCondit = { fg = c.keyword }
  g.Macro = { fg = c.func }

  g.Type = { fg = c.type }
  g.StorageClass = { fg = c.keyword }
  g.Structure = { fg = c.keyword }
  g.Typedef = { fg = c.keyword }

  g.Special = { fg = c.special }
  g.SpecialChar = { fg = c.special }
  g.Tag = { fg = c.keyword }
  g.Delimiter = { fg = c.subtle }
  g.Debug = { fg = c.special }

  g.Underlined = { fg = c.blue, underline = true }
  g.Bold = { bold = true }
  g.Italic = { italic = true }
  g.Ignore = { fg = c.dim }
  g.Error = { fg = c.red }
  g.Todo = { fg = c.home, bold = true }

  -- ── 6.1 Syntax: tree-sitter captures ────────────────────────────────────
  g["@variable"] = { fg = c.text }
  g["@variable.builtin"] = { fg = c.keyword, italic = true }
  g["@variable.parameter"] = { fg = c.text, italic = true }
  g["@variable.parameter.builtin"] = { fg = c.text, italic = true }
  g["@variable.member"] = { fg = c.text }
  g["@property"] = { fg = c.text }
  g["@module"] = { fg = c.text }
  g["@module.builtin"] = { fg = c.text }

  g["@constant"] = { fg = c.special }
  g["@constant.builtin"] = { fg = c.special }
  g["@constant.macro"] = { fg = c.special }
  g["@boolean"] = { fg = c.special }
  g["@number"] = { fg = c.special }
  g["@number.float"] = { fg = c.special }

  g["@string"] = { fg = c.string }
  g["@string.documentation"] = { fg = c.muted, italic = true }
  g["@string.regexp"] = { fg = c.special }
  g["@string.escape"] = { fg = c.special }
  g["@string.special"] = { fg = c.special }
  g["@string.special.symbol"] = { fg = c.special }
  g["@string.special.path"] = { fg = c.string }
  g["@string.special.url"] = { fg = c.muted, underline = true }
  g["@character"] = { fg = c.string }
  g["@character.special"] = { fg = c.special }

  g["@type"] = { fg = c.type }
  g["@type.builtin"] = { fg = c.type }
  g["@type.definition"] = { fg = c.type }
  g["@attribute"] = { fg = c.special, italic = true }
  g["@attribute.builtin"] = { fg = c.special, italic = true }

  g["@function"] = { fg = c.func }
  g["@function.builtin"] = { fg = c.func }
  g["@function.call"] = { fg = c.func }
  g["@function.macro"] = { fg = c.func }
  g["@function.method"] = { fg = c.func }
  g["@function.method.call"] = { fg = c.func }
  g["@constructor"] = { fg = c.type }
  -- In Lua the "constructor" capture is the table braces.
  g["@constructor.lua"] = { fg = c.subtle }

  g["@keyword"] = { fg = c.keyword }
  g["@keyword.coroutine"] = { fg = c.keyword }
  g["@keyword.function"] = { fg = c.keyword }
  g["@keyword.operator"] = { fg = c.keyword }
  g["@keyword.import"] = { fg = c.keyword }
  g["@keyword.type"] = { fg = c.keyword }
  g["@keyword.modifier"] = { fg = c.keyword }
  g["@keyword.repeat"] = { fg = c.keyword }
  g["@keyword.return"] = { fg = c.keyword }
  g["@keyword.debug"] = { fg = c.keyword }
  g["@keyword.exception"] = { fg = c.keyword }
  g["@keyword.conditional"] = { fg = c.keyword }
  g["@keyword.conditional.ternary"] = { fg = c.subtle }
  g["@keyword.directive"] = { fg = c.keyword }
  g["@keyword.directive.define"] = { fg = c.keyword }
  g["@label"] = { fg = c.keyword }

  g["@operator"] = { fg = c.subtle }
  g["@punctuation.delimiter"] = { fg = c.subtle }
  g["@punctuation.bracket"] = { fg = c.subtle }
  -- Interpolation delimiters such as ${ and }.
  g["@punctuation.special"] = { fg = c.special }

  g["@comment"] = { fg = c.muted, italic = true }
  g["@comment.documentation"] = { fg = c.muted, italic = true }
  g["@comment.error"] = { fg = c.red }
  g["@comment.warning"] = { fg = c.yellow_text }
  g["@comment.todo"] = { fg = c.home, bold = true }
  g["@comment.note"] = { fg = c.blue }

  -- ── 6.2 Markup and data ─────────────────────────────────────────────────
  g["@tag"] = { fg = c.keyword }
  g["@tag.builtin"] = { fg = c.keyword }
  g["@tag.attribute"] = { fg = c.func }
  g["@tag.delimiter"] = { fg = c.subtle }
  -- CSS: class and id selectors are functions, values and units are special.
  g["@tag.css"] = { fg = c.keyword }
  g["@type.css"] = { fg = c.func }
  g["@constant.css"] = { fg = c.func }
  g["@property.css"] = { fg = c.text }
  g["@string.css"] = { fg = c.special }
  g["@number.css"] = { fg = c.special }
  g["@keyword.directive.css"] = { fg = c.keyword }
  -- TOML and INI section headers.
  g["@property.toml"] = { fg = c.text }
  g["@type.toml"] = { fg = c.keyword }
  g["@type.ini"] = { fg = c.keyword }

  -- ── 6.3 Markdown ────────────────────────────────────────────────────────
  g["@markup.heading"] = { fg = c.keyword, bold = true }
  g["@markup.strong"] = { fg = c.text, bold = true }
  g["@markup.italic"] = { fg = c.text, italic = true }
  g["@markup.strikethrough"] = { fg = c.muted, strikethrough = true }
  g["@markup.underline"] = { underline = true }
  g["@markup.quote"] = { fg = c.subtle, italic = true }
  g["@markup.math"] = { fg = c.special }
  g["@markup.link"] = { fg = c.subtle }
  g["@markup.link.label"] = { fg = c.blue, underline = true }
  g["@markup.link.url"] = { fg = c.muted, underline = true }
  g["@markup.raw"] = { fg = c.string }
  g["@markup.raw.block"] = { fg = c.text }
  g["@markup.raw.delimiter"] = { fg = c.muted }
  g["@label.markdown"] = { fg = c.muted }
  g["@markup.list"] = { fg = c.keyword }
  g["@markup.list.checked"] = { fg = c.keyword }
  g["@markup.list.unchecked"] = { fg = c.keyword }
  g["@punctuation.special.markdown"] = { fg = c.subtle }

  -- ── 6.5 Diff, merge and version control ─────────────────────────────────
  g.DiffAdd = { bg = c.diff_add }
  g.DiffDelete = { fg = c.dim, bg = c.diff_delete }
  g.DiffChange = { bg = c.diff_change }
  g.DiffText = { bg = c.diff_change_strong }
  g.DiffTextAdd = { bg = c.diff_add_strong }
  g.Added = { fg = c.func }
  g.Changed = { fg = c.blue }
  g.Removed = { fg = c.red }

  g["@diff.plus"] = { fg = c.func }
  g["@diff.minus"] = { fg = c.red }
  g["@diff.delta"] = { fg = c.blue }
  g.diffAdded = { fg = c.func }
  g.diffRemoved = { fg = c.red }
  g.diffChanged = { fg = c.blue }
  g.diffFile = { fg = c.keyword, bold = true }
  g.diffOldFile = { fg = c.keyword, bold = true }
  g.diffNewFile = { fg = c.keyword, bold = true }
  g.diffLine = { fg = c.special }
  g.diffSubname = { fg = c.special }
  g.diffIndexLine = { fg = c.muted }
  g.diffNoEOL = { fg = c.muted }
  g["@attribute.diff"] = { fg = c.special, italic = false }
  g["@string.special.path.diff"] = { fg = c.keyword, bold = true }
  g["@constant.diff"] = { fg = c.muted }

  -- ── 6.6 Diagnostics and debugging ───────────────────────────────────────
  g.DiagnosticError = { fg = c.red }
  g.DiagnosticWarn = { fg = c.yellow_text }
  g.DiagnosticInfo = { fg = c.blue }
  g.DiagnosticHint = { fg = c.cyan }
  g.DiagnosticOk = { fg = c.func }
  g.DiagnosticSignError = { fg = c.red }
  g.DiagnosticSignWarn = { fg = c.yellow }
  g.DiagnosticSignInfo = { fg = c.blue }
  g.DiagnosticSignHint = { fg = c.cyan }
  g.DiagnosticVirtualTextError = { fg = c.red, bg = c.error_bg }
  g.DiagnosticVirtualTextWarn = { fg = c.yellow_text, bg = c.warning_bg }
  g.DiagnosticVirtualTextInfo = { fg = c.blue, bg = c.info_bg }
  g.DiagnosticVirtualTextHint = { fg = c.cyan, bg = c.info_bg }
  g.DiagnosticUnderlineError = { undercurl = true, sp = c.red }
  g.DiagnosticUnderlineWarn = { undercurl = true, sp = c.yellow }
  g.DiagnosticUnderlineInfo = { undercurl = true, sp = c.blue }
  g.DiagnosticUnderlineHint = { undercurl = true, sp = c.cyan }
  g.DiagnosticUnnecessary = { fg = c.dim }
  g.DiagnosticDeprecated = { strikethrough = true }

  g.debugPC = { bg = c.debug_line }
  g.debugBreakpoint = { fg = c.red }
  g.DapBreakpoint = { fg = c.red }
  g.DapBreakpointCondition = { fg = c.red }
  g.DapBreakpointRejected = { fg = c.dim }
  g.DapLogPoint = { fg = c.blue }
  g.DapStopped = { fg = c.yellow }
  g.DapStoppedLine = { bg = c.debug_line }

  -- ── LSP ─────────────────────────────────────────────────────────────────
  g.LspReferenceText = { bg = c.hl_med }
  g.LspReferenceRead = { bg = c.hl_med }
  g.LspReferenceWrite = { bg = c.hl_med }
  g.LspInlayHint = { fg = c.muted, bg = c.surface }
  g.LspCodeLens = { fg = c.muted }
  g.LspCodeLensSeparator = { fg = c.dim }
  g.LspSignatureActiveParameter = { fg = c.home, bold = true }

  -- Semantic tokens refine a role; they never move a token to another one.
  -- Empty groups leave the tree-sitter colour in place.
  g["@lsp.type.variable"] = {}
  g["@lsp.type.comment"] = {}
  g["@lsp.type.operator"] = {}
  g["@lsp.type.keyword"] = {}
  g["@lsp.type.string"] = {}
  g["@lsp.type.number"] = {}
  g["@lsp.type.property"] = { fg = c.text }
  g["@lsp.type.namespace"] = { fg = c.text }
  g["@lsp.type.parameter"] = { fg = c.text, italic = true }
  g["@lsp.type.function"] = { fg = c.func }
  g["@lsp.type.method"] = { fg = c.func }
  g["@lsp.type.macro"] = { fg = c.func }
  g["@lsp.type.type"] = { fg = c.type }
  g["@lsp.type.class"] = { fg = c.type }
  g["@lsp.type.interface"] = { fg = c.type }
  g["@lsp.type.enum"] = { fg = c.type }
  g["@lsp.type.struct"] = { fg = c.type }
  g["@lsp.type.builtinType"] = { fg = c.type }
  g["@lsp.type.typeAlias"] = { fg = c.type }
  g["@lsp.type.typeParameter"] = { fg = c.type, italic = true }
  g["@lsp.type.lifetime"] = { fg = c.type, italic = true }
  g["@lsp.type.enumMember"] = { fg = c.special }
  g["@lsp.type.escapeSequence"] = { fg = c.special }
  g["@lsp.type.formatSpecifier"] = { fg = c.special }
  g["@lsp.type.decorator"] = { fg = c.special, italic = true }
  g["@lsp.type.attributeBracket"] = { fg = c.special, italic = true }
  g["@lsp.type.builtinAttribute"] = { fg = c.special, italic = true }
  g["@lsp.type.derive"] = { fg = c.special, italic = true }
  g["@lsp.type.selfKeyword"] = { fg = c.keyword, italic = true }
  g["@lsp.type.selfTypeKeyword"] = { fg = c.keyword, italic = true }
  g["@lsp.type.unresolvedReference"] = { fg = c.red }
  g["@lsp.typemod.variable.constant"] = { fg = c.special }
  g["@lsp.typemod.variable.readonly.defaultLibrary"] = { fg = c.special }
  g["@lsp.mod.deprecated"] = { strikethrough = true }

  -- ── Integrations ────────────────────────────────────────────────────────
  -- gitsigns: gutter markers added, modified, deleted.
  g.GitSignsAdd = { fg = c.func }
  g.GitSignsChange = { fg = c.blue }
  g.GitSignsDelete = { fg = c.red }
  g.GitSignsTopdelete = { fg = c.red }
  g.GitSignsChangedelete = { fg = c.blue }
  g.GitSignsUntracked = { fg = c.func }
  g.GitSignsAddInline = { bg = c.diff_add_strong }
  g.GitSignsChangeInline = { bg = c.diff_change_strong }
  g.GitSignsDeleteInline = { bg = c.diff_delete_strong }
  g.GitSignsAddPreview = { bg = c.diff_add }
  g.GitSignsDeletePreview = { bg = c.diff_delete }
  g.GitSignsCurrentLineBlame = { fg = c.muted, italic = true }

  -- telescope
  g.TelescopeNormal = { fg = c.text, bg = c.surface }
  g.TelescopeBorder = { fg = c.overlay, bg = c.surface }
  g.TelescopeTitle = { fg = c.home, bg = c.surface, bold = true }
  g.TelescopePromptNormal = { fg = c.text, bg = c.surface }
  g.TelescopePromptBorder = { fg = c.overlay, bg = c.surface }
  g.TelescopePromptPrefix = { fg = c.home }
  g.TelescopePromptCounter = { fg = c.muted }
  g.TelescopeSelection = { fg = c.text, bg = c.hl_high }
  g.TelescopeSelectionCaret = { fg = c.home, bg = c.hl_high }
  g.TelescopeMultiSelection = { bg = c.hl_med }
  g.TelescopeMultiIcon = { fg = c.home }
  g.TelescopeMatching = { fg = c.home, bold = true }
  g.TelescopeResultsComment = { fg = c.muted }

  -- Completion kinds, shared by nvim-cmp and blink.cmp.
  local kinds = {
    Function = c.func,
    Method = c.func,
    Constructor = c.func,
    Class = c.type,
    Interface = c.type,
    Struct = c.type,
    Enum = c.type,
    TypeParameter = c.type,
    Keyword = c.keyword,
    Operator = c.subtle,
    Constant = c.special,
    EnumMember = c.special,
    Value = c.special,
    Unit = c.special,
    Color = c.special,
    Variable = c.text,
    Field = c.text,
    Property = c.text,
    Module = c.text,
    Reference = c.text,
    Event = c.text,
    Text = c.subtle,
    Snippet = c.subtle,
    File = c.subtle,
    Folder = c.blue,
  }

  -- nvim-cmp
  g.CmpItemAbbr = { fg = c.text }
  g.CmpItemAbbrDeprecated = { fg = c.muted, strikethrough = true }
  g.CmpItemAbbrMatch = { fg = c.home, bold = true }
  g.CmpItemAbbrMatchFuzzy = { fg = c.home, bold = true }
  g.CmpItemMenu = { fg = c.muted }
  g.CmpItemKind = { fg = c.subtle }
  g.CmpGhostText = { fg = c.dim }

  -- blink.cmp
  g.BlinkCmpMenu = { fg = c.text, bg = c.surface }
  g.BlinkCmpMenuBorder = { fg = c.overlay, bg = c.surface }
  g.BlinkCmpMenuSelection = { fg = c.text, bg = c.hl_high }
  g.BlinkCmpScrollBarThumb = { bg = c.dim }
  g.BlinkCmpScrollBarGutter = { bg = c.surface }
  g.BlinkCmpLabel = { fg = c.text }
  g.BlinkCmpLabelDeprecated = { fg = c.muted, strikethrough = true }
  g.BlinkCmpLabelMatch = { fg = c.home, bold = true }
  g.BlinkCmpLabelDetail = { fg = c.muted }
  g.BlinkCmpLabelDescription = { fg = c.muted }
  g.BlinkCmpSource = { fg = c.muted }
  g.BlinkCmpKind = { fg = c.subtle }
  g.BlinkCmpGhostText = { fg = c.dim }
  g.BlinkCmpDoc = { fg = c.text, bg = c.surface }
  g.BlinkCmpDocBorder = { fg = c.overlay, bg = c.surface }
  g.BlinkCmpDocSeparator = { fg = c.overlay, bg = c.surface }
  g.BlinkCmpSignatureHelp = { fg = c.text, bg = c.surface }
  g.BlinkCmpSignatureHelpBorder = { fg = c.overlay, bg = c.surface }
  g.BlinkCmpSignatureHelpActiveParameter = { fg = c.home, bold = true }

  for kind, colour in pairs(kinds) do
    g["CmpItemKind" .. kind] = { fg = colour }
    g["BlinkCmpKind" .. kind] = { fg = colour }
  end

  -- which-key
  g.WhichKey = { fg = c.home }
  g.WhichKeyGroup = { fg = c.subtle }
  g.WhichKeyDesc = { fg = c.text }
  g.WhichKeySeparator = { fg = c.muted }
  g.WhichKeyValue = { fg = c.muted }
  g.WhichKeyNormal = { fg = c.text, bg = c.surface }
  g.WhichKeyBorder = { fg = c.overlay, bg = c.surface }
  g.WhichKeyTitle = { fg = c.home, bg = c.surface, bold = true }

  -- snacks.nvim: picker, explorer, dashboard, indent guides, notifier, input.
  g.SnacksNormal = { fg = c.text, bg = c.surface }
  g.SnacksBackdrop = { bg = c.mantle }
  g.SnacksPicker = { fg = c.text, bg = c.surface }
  g.SnacksPickerBorder = { fg = c.overlay, bg = c.surface }
  g.SnacksPickerTitle = { fg = c.home, bg = c.surface, bold = true }
  g.SnacksPickerPrompt = { fg = c.home }
  g.SnacksPickerMatch = { fg = c.home, bold = true }
  g.SnacksPickerListCursorLine = { bg = c.hl_high }
  g.SnacksPickerPreviewCursorLine = { bg = c.hl_low }
  g.SnacksPickerDir = { fg = c.muted }
  g.SnacksPickerPathHidden = { fg = c.muted }
  g.SnacksPickerPathIgnored = { fg = c.dim }
  g.SnacksPickerTotals = { fg = c.muted }
  g.SnacksPickerBufFlags = { fg = c.muted }
  g.SnacksPickerKeymapRhs = { fg = c.muted }
  g.SnacksPickerSelected = { fg = c.home }
  g.SnacksPickerToggle = { fg = c.subtle, bg = c.surface }
  g.SnacksPickerGitStatusAdded = { fg = c.func }
  g.SnacksPickerGitStatusUntracked = { fg = c.func }
  g.SnacksPickerGitStatusModified = { fg = c.blue }
  g.SnacksPickerGitStatusStaged = { fg = c.blue }
  g.SnacksPickerGitStatusDeleted = { fg = c.red }
  g.SnacksPickerGitStatusUnmerged = { fg = c.red }
  g.SnacksPickerGitStatusRenamed = { fg = c.cyan }
  g.SnacksPickerGitStatusIgnored = { fg = c.dim }
  g.SnacksIndent = { fg = c.overlay }
  g.SnacksIndentScope = { fg = c.dim }
  g.SnacksIndentChunk = { fg = c.dim }
  g.SnacksDashboardHeader = { fg = c.home }
  g.SnacksDashboardIcon = { fg = c.home }
  g.SnacksDashboardKey = { fg = c.home }
  g.SnacksDashboardDesc = { fg = c.text }
  g.SnacksDashboardTitle = { fg = c.keyword, bold = true }
  g.SnacksDashboardFooter = { fg = c.muted }
  g.SnacksDashboardSpecial = { fg = c.special }
  g.SnacksDashboardDir = { fg = c.muted }
  g.SnacksDashboardFile = { fg = c.text }
  g.SnacksInputNormal = { fg = c.text, bg = c.surface }
  g.SnacksInputBorder = { fg = c.overlay, bg = c.surface }
  g.SnacksInputTitle = { fg = c.home, bg = c.surface, bold = true }
  g.SnacksInputIcon = { fg = c.home }
  g.SnacksNotifierInfo = { fg = c.text, bg = c.surface }
  g.SnacksNotifierWarn = { fg = c.text, bg = c.surface }
  g.SnacksNotifierError = { fg = c.text, bg = c.surface }
  g.SnacksNotifierDebug = { fg = c.subtle, bg = c.surface }
  g.SnacksNotifierTrace = { fg = c.subtle, bg = c.surface }
  g.SnacksNotifierBorderInfo = { fg = c.blue, bg = c.surface }
  g.SnacksNotifierBorderWarn = { fg = c.yellow, bg = c.surface }
  g.SnacksNotifierBorderError = { fg = c.red, bg = c.surface }
  g.SnacksNotifierBorderDebug = { fg = c.overlay, bg = c.surface }
  g.SnacksNotifierBorderTrace = { fg = c.overlay, bg = c.surface }
  g.SnacksNotifierTitleInfo = { fg = c.blue, bg = c.surface }
  g.SnacksNotifierTitleWarn = { fg = c.yellow_text, bg = c.surface }
  g.SnacksNotifierTitleError = { fg = c.red, bg = c.surface }
  g.SnacksNotifierIconInfo = { fg = c.blue }
  g.SnacksNotifierIconWarn = { fg = c.yellow }
  g.SnacksNotifierIconError = { fg = c.red }

  -- flash.nvim: the label is the point of attention, so it is the seed.
  g.FlashBackdrop = { fg = c.muted }
  g.FlashMatch = { bg = c.search }
  g.FlashCurrent = { bg = c.search_current }
  g.FlashLabel = { fg = c.base, bg = c.seed, bold = true }
  g.FlashPrompt = { fg = c.text, bg = c.surface }
  g.FlashPromptIcon = { fg = c.home }

  -- noice.nvim
  g.NoiceCmdline = { fg = c.text, bg = c.mantle }
  g.NoiceCmdlinePopup = { fg = c.text, bg = c.surface }
  g.NoiceCmdlinePopupBorder = { fg = c.overlay, bg = c.surface }
  g.NoiceCmdlinePopupTitle = { fg = c.home, bg = c.surface, bold = true }
  g.NoiceCmdlineIcon = { fg = c.home }
  g.NoiceCmdlineIconSearch = { fg = c.yellow }
  g.NoiceCmdlinePopupBorderSearch = { fg = c.overlay, bg = c.surface }
  g.NoiceConfirm = { fg = c.text, bg = c.surface }
  g.NoiceConfirmBorder = { fg = c.overlay, bg = c.surface }
  g.NoicePopup = { fg = c.text, bg = c.surface }
  g.NoicePopupBorder = { fg = c.overlay, bg = c.surface }
  g.NoicePopupmenu = { fg = c.text, bg = c.surface }
  g.NoicePopupmenuBorder = { fg = c.overlay, bg = c.surface }
  g.NoicePopupmenuSelected = { fg = c.text, bg = c.hl_high }
  g.NoicePopupmenuMatch = { fg = c.home, bold = true }
  g.NoiceMini = { fg = c.subtle, bg = c.mantle }
  g.NoiceVirtualText = { fg = c.muted }
  g.NoiceFormatProgressDone = { fg = c.on_accent, bg = c.home }
  g.NoiceFormatProgressTodo = { fg = c.muted, bg = c.surface }
  g.NoiceLspProgressTitle = { fg = c.muted }
  g.NoiceLspProgressClient = { fg = c.subtle }
  g.NoiceLspProgressSpinner = { fg = c.home }

  -- bufferline.nvim: the tab strip. Active tab on base, the rest on mantle.
  local tab = { fg = c.muted, bg = c.mantle }
  local tab_visible = { fg = c.subtle, bg = c.mantle }
  local tab_selected = { fg = c.text, bg = c.base }
  g.BufferLineFill = { bg = c.mantle }
  g.BufferLineBackground = tab
  g.BufferLineBufferVisible = tab_visible
  g.BufferLineBufferSelected = { fg = c.text, bg = c.base, bold = true }
  g.BufferLineTab = tab
  g.BufferLineTabSelected = tab_selected
  g.BufferLineTabClose = tab
  g.BufferLineTabSeparator = { fg = c.mantle, bg = c.mantle }
  g.BufferLineTabSeparatorSelected = { fg = c.mantle, bg = c.base }
  g.BufferLineSeparator = { fg = c.mantle, bg = c.mantle }
  g.BufferLineSeparatorVisible = { fg = c.mantle, bg = c.mantle }
  g.BufferLineSeparatorSelected = { fg = c.mantle, bg = c.base }
  g.BufferLineIndicatorVisible = { fg = c.mantle, bg = c.mantle }
  g.BufferLineIndicatorSelected = { fg = c.home, bg = c.base }
  g.BufferLineCloseButton = tab
  g.BufferLineCloseButtonVisible = tab_visible
  g.BufferLineCloseButtonSelected = tab_selected
  g.BufferLineModified = { fg = c.blue, bg = c.mantle }
  g.BufferLineModifiedVisible = { fg = c.blue, bg = c.mantle }
  g.BufferLineModifiedSelected = { fg = c.blue, bg = c.base }
  g.BufferLineNumbers = tab
  g.BufferLineNumbersVisible = tab_visible
  g.BufferLineNumbersSelected = tab_selected
  g.BufferLineDuplicate = { fg = c.dim, bg = c.mantle }
  g.BufferLineDuplicateVisible = { fg = c.muted, bg = c.mantle }
  g.BufferLineDuplicateSelected = { fg = c.muted, bg = c.base }
  g.BufferLinePick = { fg = c.seed, bg = c.mantle, bold = true }
  g.BufferLinePickVisible = { fg = c.seed, bg = c.mantle, bold = true }
  g.BufferLinePickSelected = { fg = c.seed, bg = c.base, bold = true }
  g.BufferLineTruncMarker = { fg = c.dim, bg = c.mantle }
  g.BufferLineOffsetSeparator = { fg = c.overlay, bg = c.mantle }
  for level, colour in pairs({ Error = c.red, Warning = c.yellow_text, Info = c.blue, Hint = c.cyan }) do
    g["BufferLine" .. level] = { fg = colour, bg = c.mantle }
    g["BufferLine" .. level .. "Visible"] = { fg = colour, bg = c.mantle }
    g["BufferLine" .. level .. "Selected"] = { fg = colour, bg = c.base, bold = true }
    g["BufferLine" .. level .. "Diagnostic"] = { fg = colour, bg = c.mantle }
    g["BufferLine" .. level .. "DiagnosticVisible"] = { fg = colour, bg = c.mantle }
    g["BufferLine" .. level .. "DiagnosticSelected"] = { fg = colour, bg = c.base }
  end

  -- mini.icons: file-type icons, one hue per group. Orange has no colour in
  -- the palette and takes yellow; green stays with functions and additions,
  -- so the "green" icon group is cyan.
  g.MiniIconsAzure = { fg = c.blue }
  g.MiniIconsBlue = { fg = c.blue }
  g.MiniIconsCyan = { fg = c.cyan }
  g.MiniIconsGreen = { fg = c.cyan }
  g.MiniIconsGrey = { fg = c.subtle }
  g.MiniIconsOrange = { fg = c.yellow_text }
  g.MiniIconsPurple = { fg = c.keyword }
  g.MiniIconsRed = { fg = c.red }
  g.MiniIconsYellow = { fg = c.yellow_text }

  -- trouble.nvim
  g.TroubleNormal = { fg = c.text, bg = c.mantle }
  g.TroubleNormalNC = { fg = c.text, bg = c.mantle }
  g.TroubleText = { fg = c.text }
  g.TroubleCount = { fg = c.on_accent, bg = c.home }
  g.TroubleIndent = { fg = c.overlay }
  g.TroublePos = { fg = c.muted }
  g.TroubleSource = { fg = c.muted }
  g.TroubleCode = { fg = c.muted }
  g.TroubleFilename = { fg = c.text }
  g.TroubleDirectory = { fg = c.blue }

  -- todo-comments.nvim: a keyword in a comment is a signal, not code.
  g.TodoFgTODO = { fg = c.blue }
  g.TodoFgNOTE = { fg = c.cyan }
  g.TodoFgHACK = { fg = c.yellow_text }
  g.TodoFgWARN = { fg = c.yellow_text }
  g.TodoFgPERF = { fg = c.subtle }
  g.TodoFgTEST = { fg = c.subtle }
  g.TodoFgFIX = { fg = c.red }
  g.TodoBgTODO = { fg = c.base, bg = c.blue, bold = true }
  g.TodoBgNOTE = { fg = c.base, bg = c.cyan, bold = true }
  g.TodoBgHACK = { fg = c.base, bg = c.yellow, bold = true }
  g.TodoBgWARN = { fg = c.base, bg = c.yellow, bold = true }
  g.TodoBgPERF = { fg = c.base, bg = c.subtle, bold = true }
  g.TodoBgTEST = { fg = c.base, bg = c.subtle, bold = true }
  g.TodoBgFIX = { fg = c.base, bg = c.red, bold = true }
  g.TodoSignTODO = { fg = c.blue }
  g.TodoSignNOTE = { fg = c.cyan }
  g.TodoSignHACK = { fg = c.yellow }
  g.TodoSignWARN = { fg = c.yellow }
  g.TodoSignPERF = { fg = c.subtle }
  g.TodoSignTEST = { fg = c.subtle }
  g.TodoSignFIX = { fg = c.red }

  -- lazy.nvim and mason.nvim windows
  g.LazyNormal = { fg = c.text, bg = c.surface }
  g.LazyH1 = { fg = c.on_accent, bg = c.home, bold = true }
  g.LazyH2 = { fg = c.keyword, bold = true }
  g.LazyButton = { fg = c.text, bg = c.hl_med }
  g.LazyButtonActive = { fg = c.on_accent, bg = c.home, bold = true }
  g.LazySpecial = { fg = c.home }
  g.LazyProgressDone = { fg = c.home }
  g.LazyProgressTodo = { fg = c.overlay }
  g.LazyComment = { fg = c.muted }
  g.LazyDimmed = { fg = c.muted }
  g.LazyProp = { fg = c.subtle }
  g.LazyReasonPlugin = { fg = c.keyword }
  g.LazyReasonEvent = { fg = c.yellow_text }
  g.LazyReasonKeys = { fg = c.special }
  g.LazyReasonCmd = { fg = c.func }
  g.LazyReasonFt = { fg = c.type }
  g.LazyReasonStart = { fg = c.blue }
  g.LazyReasonSource = { fg = c.cyan }
  g.LazyReasonRequire = { fg = c.subtle }
  g.LazyReasonImport = { fg = c.subtle }
  g.LazyReasonRuntime = { fg = c.subtle }
  g.MasonNormal = { fg = c.text, bg = c.surface }
  g.MasonHeader = { fg = c.on_accent, bg = c.home, bold = true }
  g.MasonHeaderSecondary = { fg = c.on_accent, bg = c.home, bold = true }
  g.MasonHighlight = { fg = c.home }
  g.MasonHighlightBlock = { fg = c.on_accent, bg = c.home }
  g.MasonHighlightBlockBold = { fg = c.on_accent, bg = c.home, bold = true }
  g.MasonHighlightSecondary = { fg = c.blue }
  g.MasonMuted = { fg = c.muted }
  g.MasonMutedBlock = { fg = c.subtle, bg = c.hl_med }
  g.MasonMutedBlockBold = { fg = c.subtle, bg = c.hl_med, bold = true }
  g.MasonError = { fg = c.red }
  g.MasonWarning = { fg = c.yellow_text }

  -- treesitter-context
  g.TreesitterContext = { bg = c.hl_low }
  g.TreesitterContextLineNumber = { fg = c.muted, bg = c.hl_low }
  g.TreesitterContextBottom = { underline = true, sp = c.overlay }

  return g
end
