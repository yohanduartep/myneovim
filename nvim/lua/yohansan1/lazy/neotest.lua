return {
	"nvim-neotest/neotest",
	dependencies = {
		"nvim-neotest/nvim-nio",
		"nvim-lua/plenary.nvim",
		"antoinemadec/FixCursorHold.nvim",
		"nvim-treesitter/nvim-treesitter",
		"fredrikaverpil/neotest-golang",
		"leoluz/nvim-dap-go",
	},
	config = function()
		local neotest = require("neotest")
		local keymap = vim.keymap.set

		-- Setup Neotest
		neotest.setup({
			adapters = {
				require("neotest-golang")({
					dap = { justMyCode = false },
					go_test_args = { "-v", "-count=1" },
					runner = "gotestsum",
					gotestsum_args = { "--format", "standard-verbose" },
				}),
			},
		})

		-- Keymaps
		local opts = { silent = true, noremap = true }

		keymap("n", "<leader>tr", function()
			neotest.run.run({ suite = false, testify = true })
		end, vim.tbl_extend("force", opts, { desc = "Run Nearest Test" }))

		keymap("n", "<leader>ts", function()
			neotest.run.run({ suite = true, testify = true })
		end, vim.tbl_extend("force", opts, { desc = "Run Test Suite" }))

		keymap("n", "<leader>td", function()
			neotest.run.run({ suite = false, testify = true, strategy = "dap" })
		end, vim.tbl_extend("force", opts, { desc = "Debug Nearest Test" }))

		keymap("n", "<leader>tv", function()
			neotest.summary.toggle()
		end, vim.tbl_extend("force", opts, { desc = "Toggle Summary" }))

		keymap("n", "<leader>to", function()
			neotest.output.open()
		end, vim.tbl_extend("force", opts, { desc = "Open Test Output" }))

		keymap("n", "<leader>ta", function()
			neotest.run.run(vim.loop.cwd())
		end, vim.tbl_extend("force", opts, { desc = "Run All Tests in CWD" }))
	end,
}
