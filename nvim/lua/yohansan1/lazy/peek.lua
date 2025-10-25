return {
	{
		"toppair/peek.nvim",
		event = "VeryLazy",
		build = "deno task --quiet build:fast",
		config = function()
			local peek = require("peek")
			peek.setup({
				filetype = { "markdown", "conf" },
				app = "browser",
				theme = "dark",
			})

			vim.api.nvim_create_user_command("PeekOpen", function()
				peek.open()
			end, {})
			vim.api.nvim_create_user_command("PeekClose", function()
				peek.close()
			end, {})
		end,
	},
}
