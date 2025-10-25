return {
	{
		"folke/trouble.nvim",
		config = function()
			require("trouble").setup({ icons = false })

			local map = vim.keymap.set
			map("n", "<leader>tt", require("trouble").toggle, { desc = "Toggle Trouble" })
			map("n", "[t", function()
				require("trouble").next({ skip_groups = true, jump = true })
			end, { desc = "Next Trouble" })
			map("n", "]t", function()
				require("trouble").previous({ skip_groups = true, jump = true })
			end, { desc = "Previous Trouble" })
		end,
	},
}
