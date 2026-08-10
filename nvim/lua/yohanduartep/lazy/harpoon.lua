return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	event = "VeryLazy",
	config = function()
		local harpoon = require("harpoon")
		harpoon:setup()
		local map = vim.keymap.set
		local opts = { silent = true, desc = "Harpoon" }

		map("n", "<leader>A", function()
			harpoon:list():prepend()
		end, opts)
		map("n", "<leader>a", function()
			harpoon:list():add()
		end, opts)
		map("n", "<C-e>", function()
			harpoon.ui:toggle_quick_menu(harpoon:list())
		end, opts)

		-- Mapear <leader>h1..9 para navegar
		for i = 1, 9 do
			map("n", string.format("<leader>h%d", i), function()
				harpoon:list():select(i)
			end, vim.tbl_extend("force", opts, { desc = "Harpoon file " .. i }))
		end
	end,
}
