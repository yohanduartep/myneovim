return {
	"nvim-tree/nvim-tree.lua",
	version = "*",
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		require("nvim-tree").setup({
			sort_by = "case_sensitive",
			view = {
				width = 24,
			},
			renderer = {
				group_empty = true,
				highlight_git = "icon",
				highlight_opened_files = "name",
				icons = {
					web_devicons = {
						file = {
							color = false,
						},
						folder = {
							color = false,
						},
					},
				},
			},
			actions = {
				open_file = {
					quit_on_open = false,
				},
			},
		})
		local map = vim.keymap.set
		map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle NvimTree", silent = true })
	end,
}
