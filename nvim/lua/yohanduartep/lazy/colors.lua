---@diagnostic disable: undefined-global
local function ColorMyPencils(color)
	color = color or "default"
	vim.cmd.colorscheme(color)

	local colors = {
		base = "#ffc7e3",
		palepink = "#ee88ac",
		pink = "#ff93c9",
		darkpink = "#87325c",
		darkerpink = "#5e4350",
		green = "#9bcfb4",
		blue = "#9ad3db",
		yellow = "#c0b627",
	}

	vim.api.nvim_set_hl(0, "YankHighlight", { bg = colors.darkerpink, fg = colors.base })

	vim.api.nvim_create_autocmd("TextYankPost", {
		pattern = "*",
		callback = function()
			vim.highlight.on_yank({
				higroup = "YankHighlight",
				timeout = 200,
			})
		end,
	})

	local highlights = {
		-- Base
		CursorLineNr = { fg = colors.base, bg = colors.darkpink },
		ColorColumn = { bg = colors.darkpink },
		Normal = { fg = colors.base, bg = "none" },
		NormalFloat = { fg = colors.base, bg = "none" },
		NormalNC = { bg = colors.darkerpink },
		Visual = { fg = colors.base, bg = colors.darkpink },
		VisualNC = { fg = colors.base },
		VisualNOS = { bg = colors.darkpink },
		LineNr = { fg = colors.darkerpink },
		SignColumn = { fg = colors.blue },
		VertSplit = { fg = colors.darkerpink },
		StatusLine = { fg = colors.base, bg = colors.darkpink },
		StatusLineNC = { fg = colors.base, bg = colors.darkpink },
		TabLine = { fg = colors.base, bg = colors.darkpink },
		TabLineSel = { bg = colors.darkpink },
		WinBar = { bg = colors.darkerpink },
		WinBarNC = { bg = colors.darkerpink },

		-- Comments / Documentation
		["@comment.error"] = { fg = colors.palepink },
		["@comment.note"] = { fg = colors.base, bg = colors.darkerpink },
		["@comment.todo"] = { fg = colors.base, bg = colors.darkerpink },
		["@comment.warning"] = { fg = colors.darkerpink },
		Comment = { fg = colors.darkerpink },
		SpecialComment = { fg = colors.darkerpink },

		-- Constants / Numbers / Keywords
		["@constant"] = { fg = colors.pink },
		["@constant.builtin"] = { fg = colors.pink },
		["@constant.css"] = { fg = colors.palepink },
		["@constant.macro"] = { fg = colors.pink },
		["@constructor"] = { fg = colors.pink },
		Number = { fg = colors.pink },
		Operator = { fg = colors.yellow },
		Keyword = { fg = colors.darkpink },
		Conditional = { fg = colors.green },
		Define = { fg = colors.green },
		PreCondit = { fg = colors.green },
		StorageClass = { fg = colors.blue },
		Structure = { fg = colors.blue },

		-- Functions / Methods / Calls
		["@function"] = { fg = colors.palepink },
		["@function.builtin"] = { fg = colors.palepink },
		["@function.call.bash"] = { fg = colors.pink },
		["@function.method"] = { fg = colors.palepink },
		["@lsp.type.method.javascript"] = { fg = colors.palepink },
		Function = { fg = colors.palepink },
		FunctionName = { fg = colors.palepink },

		-- Variables / Parameters / Properties
		["@variable"] = { fg = colors.base },
		["@variable.builtin.javascript"] = { fg = colors.base },
		["@variable.member.javascript"] = { fg = colors.palepink },
		["@variable.parameter"] = { fg = colors.base },
		["@variable.parameter.builtin"] = { fg = colors.palepink },
		["@variable.tmux"] = { fg = colors.palepink },
		["@parameter"] = { fg = colors.darkpink },
		["@property"] = { fg = colors.blue },
		["@property.hyprlang"] = { fg = colors.darkpink },

		-- Types / Interfaces
		["@type"] = { fg = colors.green },
		["@type.builtin"] = { fg = colors.green },
		["@interface"] = { fg = colors.blue },
		BlinkCmpKindClass = { fg = colors.palepink },
		BlinkCmpKindInterface = { fg = colors.palepink },

		-- Labels / Punctuation / Delimiters
		["@label"] = { fg = colors.darkpink },
		["@punctuation"] = { fg = colors.darkpink },
		["@punctuation.special"] = { fg = colors.darkpink },
		Delimiter = { fg = colors.darkpink },
		Repeat = { fg = colors.blue },

		-- Strings / Regexp / Escapes
		["@string.escape"] = { fg = colors.green },
		["@string.regexp"] = { fg = colors.blue },
		["@string.special.url"] = { fg = colors.blue },
		String = { fg = colors.blue },
		htmlString = { fg = colors.blue },

		-- Diff / Git / Diagnostic
		["@diff.delta"] = { fg = colors.base, bg = colors.darkerpink },
		["@diff.minus"] = { fg = colors.base, bg = colors.darkpink },
		["@diff.plus"] = { fg = colors.base, bg = colors.blue },
		DiffAdd = { bg = colors.green },
		DiffChange = { bg = colors.blue },
		DiffDelete = { bg = colors.darkpink },
		DiffText = { bg = colors.darkerpink },

		DiagnosticError = { fg = colors.palepink },
		DiagnosticWarn = { fg = colors.yellow },
		DiagnosticInfo = { fg = colors.blue },
		DiagnosticHint = { fg = colors.green },
		DiagnosticUnderlineError = { sp = colors.darkpink, underline = true },
		DiagnosticUnderlineWarn = { sp = colors.yellow, underline = true },
		DiagnosticUnderlineInfo = { sp = colors.blue, underline = true },
		DiagnosticUnderlineHint = { sp = colors.green, underline = true },

		-- Telescope
		TelescopeBorder = { bg = colors.darkerpink },
		TelescopePreviewTitle = { fg = colors.palepink },
		TelescopePromptMatching = { fg = colors.palepink },
		TelescopePromptPrefix = { fg = colors.blue },
		TelescopeSelection = { bg = colors.darkerpink },
		TelescopeSelectionCaret = { fg = colors.palepink, bg = colors.darkerpink },
		TelescopeTitle = { fg = colors.palepink, bold = true },

		-- Float / Popup / Pmenu
		Pmenu = { bg = colors.darkerpink, fg = colors.base },
		PmenuSel = { bg = colors.darkerpink, fg = colors.base },
		PmenuSbar = { bg = colors.darkerpink },
		PmenuThumb = { bg = colors.darkerpink },
		FloatBorder = { bg = colors.darkerpink },
		Float = { fg = colors.pink },
		FloatTitle = { bg = colors.darkerpink },

		-- HTML / Markup
		htmlArg = { fg = colors.palepink },
		htmlEndTag = { fg = colors.green },
		htmlSpecialTagName = { fg = colors.yellow },
		htmlTag = { fg = colors.green },
		htmlTagN = { fg = colors.green },
		htmlTagName = { fg = colors.green },
		htmlTitle = { fg = colors.blue },
		["@markup.heading"] = { fg = colors.palepink },

		-- Misc
		Underlined = { fg = colors.palepink, underline = true },
		Cursor = { bg = colors.darkerpink },
		CursorColumn = { bg = colors.darkerpink },
		MatchParen = { fg = colors.base, bg = colors.darkpink },
		Search = { fg = colors.base, bg = colors.darkpink },
	}

	for group, opts in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, opts)
	end
end

ColorMyPencils("default")

return {
	{
		"norcalli/nvim-colorizer.lua",
		config = function()
			require("colorizer").setup()
		end,
	},
}
