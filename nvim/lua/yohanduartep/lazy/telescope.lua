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
				prompt_prefix = " > ",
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

		-- Live grep anywhere in project
		map("n", "<leader>ps", function()
			local opts = {}
			local git_root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]
			if vim.v.shell_error == 0 then
				opts.cwd = git_root
			else
				opts.cwd = vim.fn.getcwd()
			end
			require("telescope.builtin").live_grep(opts)
		end, { silent = true })
		-- Live grep only inside current file’s folder
		map("n", "<leader>pw", function()
			builtin.live_grep({ search_dirs = { vim.fn.expand("%:p:h") } })
		end, opts)

		-- Grep for word under cursor (cword / WORD)
		map("n", "<leader>pWs", function()
			builtin.grep_string({ search = vim.fn.expand("<cWORD>") })
		end, opts)

		map("n", "<leader>pws", function()
			builtin.grep_string({ search = vim.fn.expand("<cword>") })
		end, opts)
	end,
}
