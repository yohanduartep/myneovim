return {
	"nvim-telescope/telescope.nvim",
	branch = "0.1.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},
	config = function()
		local telescope = require("telescope")
		local builtin = require("telescope.builtin")
		local map = vim.keymap.set
		local opts = { silent = true }

		telescope.setup({
			defaults = {
				prompt_prefix = "🔍 ",
				selection_caret = " ",
				path_display = { "truncate" },
			},
			pickers = {
				find_files = { hidden = true },
			},
			extensions = {},
		})

		-- Keymaps
		map("n", "<C-p>", builtin.git_files, opts)
		map("n", "<leader>pf", builtin.find_files, opts)
		map("n", "<leader>vh", builtin.help_tags, opts)

		map("n", "<leader>ps", function()
			builtin.grep_string({ search = vim.fn.input("Grep > ") })
		end, opts)

		map("n", "<leader>pWs", function()
			builtin.grep_string({ search = vim.fn.expand("<cWORD>") })
		end, opts)

		map("n", "<leader>pws", function()
			builtin.grep_string({ search = vim.fn.expand("<cword>") })
		end, opts)
	end,
}
