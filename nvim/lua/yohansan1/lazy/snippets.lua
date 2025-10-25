return {
	{
		"L3MON4D3/LuaSnip",
		version = "v2.*",
		build = "make install_jsregexp",
		dependencies = { "rafamadriz/friendly-snippets" },
		config = function()
			local ls = require("luasnip")
			local map = vim.keymap.set
			local opts = { silent = true }

			ls.filetype_extend("javascript", { "jsdoc" })

			map("i", "<C-s>e", function()
				ls.expand()
			end, opts)
			map({ "i", "s" }, "<C-s>;", function()
				ls.jump(1)
			end, opts)
			map({ "i", "s" }, "<C-s>,", function()
				ls.jump(-1)
			end, opts)

			map({ "i", "s" }, "<C-E>", function()
				if ls.choice_active() then
					ls.change_choice(1)
				end
			end, opts)
		end,
	},
}
