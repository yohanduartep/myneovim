return {
	{
		"j-hui/fidget.nvim",
		event = "VeryLazy",
		config = function()
			require("fidget").setup({
				notification = {
					window = { avoid = { "NvimTree" } },
				},
			})
		end,
	},
}
