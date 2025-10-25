return {
	{
		"folke/zen-mode.nvim",
		config = function()
			local zen = require("zen-mode")
			zen.setup({
				window = { width = 90, options = {} },
			})

			vim.keymap.set("n", "<leader>zz", function()
				zen.toggle()

				vim.wo.wrap = false
				vim.wo.number = true
				vim.wo.relativenumber = true

				if vim.fn.exists("ColorMyPencils") == 1 then
					ColorMyPencils()
				end
			end, { desc = "Toggle Zen Mode" })
		end,
	},
}
