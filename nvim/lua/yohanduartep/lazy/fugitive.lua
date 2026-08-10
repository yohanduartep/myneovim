return {
	"tpope/vim-fugitive",
	cmd = { "Git" },
	config = function()
		local augroup = vim.api.nvim_create_augroup("FugitiveCustom", { clear = true })

		vim.keymap.set("n", "<leader>gs", vim.cmd.Git, { desc = "Open Git status" })

		vim.api.nvim_create_autocmd("FileType", {
			group = augroup,
			pattern = "fugitive",
			callback = function()
				local opts = { buffer = 0, remap = false }

				vim.keymap.set("n", "<leader>p", function()
					vim.cmd.Git("push")
				end, opts)
				vim.keymap.set("n", "<leader>P", function()
					vim.cmd.Git({ "pull", "--rebase" })
				end, opts)
				vim.keymap.set("n", "<leader>t", ":Git push -u origin ", opts)

				vim.keymap.set("n", "gu", "<cmd>diffget //2<CR>", opts)
				vim.keymap.set("n", "gh", "<cmd>diffget //3<CR>", opts)
			end,
		})
	end,
}
