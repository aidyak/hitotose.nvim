local Util = require("hitotose.util")

local M = {}

---@alias hitotose.Highlights table<string, vim.api.keyset.highlight>

---@param theme hitotose.Theme
---@return hitotose.Highlights
function M.get(theme)
	local c = theme.colors
	local transparent = theme.config.transparent
	local bg = transparent and "NONE" or c.bg
	local bg_statusline = transparent and "NONE" or c.bg_statusline

	---@type hitotose.Highlights
	local hl = {
		-- Editor
		Normal = { fg = c.fg, bg = bg },
		NormalNC = { fg = c.fg, bg = bg },
		NormalFloat = { fg = c.fg_float, bg = c.bg_float },
		FloatBorder = { fg = c.border_highlight, bg = c.bg_float },
		FloatTitle = { fg = c.border_highlight, bg = c.bg_float },
		ColorColumn = { bg = c.bg_highlight },
		Conceal = { fg = c.dark5 },
		Cursor = { fg = c.bg, bg = c.fg },
		lCursor = { fg = c.bg, bg = c.fg },
		CursorIM = { fg = c.bg, bg = c.fg },
		CursorColumn = { bg = c.bg_highlight },
		CursorLine = { bg = c.bg_highlight },
		CursorLineNr = { fg = c.orange, bold = true },
		LineNr = { fg = c.fg_gutter },
		SignColumn = { fg = c.fg_gutter, bg = bg },
		Folded = { fg = c.blue, bg = c.fg_gutter },
		FoldColumn = { fg = c.comment, bg = bg },
		EndOfBuffer = { fg = c.bg },
		ErrorMsg = { fg = c.error },
		WarningMsg = { fg = c.warning },
		MoreMsg = { fg = c.blue },
		ModeMsg = { fg = c.fg_dark, bold = true },
		MsgArea = { fg = c.fg_dark },
		NonText = { fg = c.dark3 },
		Whitespace = { fg = c.fg_gutter },
		SpecialKey = { fg = c.dark3 },
		MatchParen = { fg = c.orange, bold = true },
		Search = { bg = c.bg_search, fg = c.fg },
		IncSearch = { bg = c.orange, fg = c.bg },
		CurSearch = { link = "IncSearch" },
		Substitute = { bg = c.red, fg = c.bg },
		Visual = { bg = c.bg_visual },
		VisualNOS = { bg = c.bg_visual },
		WildMenu = { bg = c.bg_visual },
		Directory = { fg = c.blue },
		Title = { fg = c.blue, bold = true },
		Question = { fg = c.blue },
		QuickFixLine = { bg = c.bg_visual, bold = true },

		-- Splits / windows
		WinSeparator = { fg = c.border, bold = true },
		VertSplit = { fg = c.border },

		-- Statusline
		StatusLine = { fg = c.fg_sidebar, bg = bg_statusline },
		StatusLineNC = { fg = c.fg_gutter, bg = bg_statusline },

		-- Tabline
		TabLine = { bg = c.bg_dark, fg = c.fg_gutter },
		TabLineFill = { bg = c.black },
		TabLineSel = { fg = c.bg, bg = c.blue },

		-- Pmenu
		Pmenu = { bg = c.bg_popup, fg = c.fg },
		PmenuSel = { bg = Util.darken(c.fg_gutter, 0.8) },
		PmenuSbar = { bg = Util.lighten(c.bg_popup, 0.95) },
		PmenuThumb = { bg = c.fg_gutter },

		-- Diagnostics
		DiagnosticError = { fg = c.error },
		DiagnosticWarn = { fg = c.warning },
		DiagnosticInfo = { fg = c.info },
		DiagnosticHint = { fg = c.hint },
		DiagnosticUnderlineError = { undercurl = true, sp = c.error },
		DiagnosticUnderlineWarn = { undercurl = true, sp = c.warning },
		DiagnosticUnderlineInfo = { undercurl = true, sp = c.info },
		DiagnosticUnderlineHint = { undercurl = true, sp = c.hint },

		-- Diff
		DiffAdd = { bg = c.diff.add },
		DiffChange = { bg = c.diff.change },
		DiffDelete = { bg = c.diff.delete },
		DiffText = { bg = c.diff.text },

		-- Spell
		SpellBad = { undercurl = true, sp = c.error },
		SpellCap = { undercurl = true, sp = c.warning },
		SpellLocal = { undercurl = true, sp = c.info },
		SpellRare = { undercurl = true, sp = c.hint },

		-- Syntax (legacy groups)
		Comment = { fg = c.comment, italic = true },
		Constant = { fg = c.orange },
		String = { fg = c.green },
		Character = { fg = c.green },
		Number = { fg = c.orange },
		Boolean = { fg = c.orange },
		Float = { fg = c.orange },
		Identifier = { fg = c.magenta },
		Function = { fg = c.blue },
		Statement = { fg = c.magenta },
		Conditional = { fg = c.magenta },
		Repeat = { fg = c.magenta },
		Label = { fg = c.blue },
		Operator = { fg = c.blue5 },
		Keyword = { fg = c.cyan },
		Exception = { fg = c.magenta },
		PreProc = { fg = c.cyan },
		Include = { fg = c.magenta },
		Define = { fg = c.magenta },
		Macro = { fg = c.magenta },
		PreCondit = { fg = c.cyan },
		Type = { fg = c.blue1 },
		StorageClass = { fg = c.magenta },
		Structure = { fg = c.magenta },
		Typedef = { fg = c.blue1 },
		Special = { fg = c.blue1 },
		SpecialChar = { fg = c.yellow },
		Tag = { fg = c.blue },
		Delimiter = { fg = c.fg_dark },
		SpecialComment = { fg = c.comment, italic = true },
		Debug = { fg = c.orange },
		Underlined = { underline = true },
		Bold = { bold = true },
		Italic = { italic = true },
		Error = { fg = c.error },
		Todo = { bg = c.yellow, fg = c.bg },

		-- Treesitter (subset)
		["@variable"] = { fg = c.fg },
		["@variable.builtin"] = { fg = c.red },
		["@variable.parameter"] = { fg = c.yellow },
		["@variable.member"] = { fg = c.green1 },
		["@constant"] = { fg = c.orange },
		["@constant.builtin"] = { fg = c.orange },
		["@module"] = { fg = c.fg_dark },
		["@string"] = { fg = c.green },
		["@string.escape"] = { fg = c.magenta },
		["@character"] = { fg = c.green },
		["@number"] = { fg = c.orange },
		["@boolean"] = { fg = c.orange },
		["@function"] = { fg = c.blue },
		["@function.builtin"] = { fg = c.blue1 },
		["@function.call"] = { fg = c.blue },
		["@function.method"] = { fg = c.blue },
		["@constructor"] = { fg = c.magenta },
		["@operator"] = { fg = c.blue5 },
		["@keyword"] = { fg = c.cyan },
		["@keyword.return"] = { fg = c.magenta },
		["@keyword.import"] = { fg = c.magenta },
		["@type"] = { fg = c.blue1 },
		["@type.builtin"] = { fg = c.blue1 },
		["@property"] = { fg = c.green1 },
		["@punctuation.delimiter"] = { fg = c.fg_dark },
		["@punctuation.bracket"] = { fg = c.fg_dark },
		["@tag"] = { fg = c.blue },
		["@tag.attribute"] = { fg = c.teal },
		["@comment"] = { fg = c.comment, italic = true },

		-- LSP semantic tokens (subset)
		["@lsp.type.class"] = { link = "@type" },
		["@lsp.type.function"] = { link = "@function" },
		["@lsp.type.method"] = { link = "@function.method" },
		["@lsp.type.parameter"] = { link = "@variable.parameter" },
		["@lsp.type.property"] = { link = "@property" },
		["@lsp.type.variable"] = { link = "@variable" },
		["@lsp.type.namespace"] = { link = "@module" },
		["@lsp.type.enum"] = { link = "@type" },
		["@lsp.type.interface"] = { link = "@type" },
		["@lsp.type.struct"] = { link = "@type" },
		["@lsp.type.type"] = { link = "@type" },

		-- gitsigns
		GitSignsAdd = { fg = c.gitSigns.add },
		GitSignsChange = { fg = c.gitSigns.change },
		GitSignsDelete = { fg = c.gitSigns.delete },
	}

	return hl
end

return M
