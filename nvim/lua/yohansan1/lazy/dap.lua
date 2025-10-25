local function navigate(args)
	local target_buf = args.buf
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		if vim.api.nvim_win_get_buf(win) == target_buf then
			vim.schedule(function()
				if vim.api.nvim_win_is_valid(win) then
					vim.api.nvim_set_current_win(win)
				end
			end)
			break
		end
	end
end

local function nav_autocmd(name)
	return {
		group = "DapGroup",
		pattern = string.format("*%s*", name),
		callback = navigate,
	}
end

vim.api.nvim_create_augroup("DapGroup", { clear = true })

return {
	{
		"mfussenegger/nvim-dap",
		lazy = false,
		config = function()
			local dap = require("dap")
			dap.set_log_level("INFO")

			local keymap = vim.keymap.set
			keymap("n", "<F8>", dap.continue, { desc = "Debug: Continue" })
			keymap("n", "<F10>", dap.step_over, { desc = "Debug: Step Over" })
			keymap("n", "<F11>", dap.step_into, { desc = "Debug: Step Into" })
			keymap("n", "<F12>", dap.step_out, { desc = "Debug: Step Out" })
			keymap("n", "<leader>b", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })
			keymap("n", "<leader>B", function()
				dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
			end, { desc = "Debug: Conditional Breakpoint" })
		end,
	},

	{
		"rcarriga/nvim-dap-ui",
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
		config = function()
			local dap, dapui = require("dap"), require("dapui")

			dapui.setup({
				layouts = {
					{
						elements = { { id = "scopes" }, { id = "stacks" }, { id = "breakpoints" }, { id = "watches" } },
						size = 40,
						position = "right",
					},
					{ elements = { { id = "repl" }, { id = "console" } }, size = 10, position = "bottom" },
				},
				floating = { border = "rounded" },
			})

			local function toggle_ui()
				dapui.toggle()
			end

			vim.keymap.set("n", "<leader>du", toggle_ui, { desc = "Debug: Toggle UI" })

			vim.api.nvim_create_autocmd("BufEnter", {
				group = "DapGroup",
				pattern = "*dap-repl*",
				callback = function()
					vim.wo.wrap = true
				end,
			})

			vim.api.nvim_create_autocmd("BufWinEnter", nav_autocmd("dap-repl"))
			vim.api.nvim_create_autocmd("BufWinEnter", nav_autocmd("DAP Watches"))

			dap.listeners.before.event_terminated["dapui_config"] = dapui.close
			dap.listeners.before.event_exited["dapui_config"] = dapui.close
		end,
	},

	{
		"jay-babu/mason-nvim-dap.nvim",
		dependencies = {
			"williamboman/mason.nvim",
			"mfussenegger/nvim-dap",
			"neovim/nvim-lspconfig",
		},
		config = function()
			require("mason-nvim-dap").setup({
				ensure_installed = { "delve" },
				automatic_installation = true,
				handlers = {
					function(config)
						require("mason-nvim-dap").default_setup(config)
					end,
					delve = function(config)
						table.insert(config.configurations, {
							type = "delve",
							name = "Launch File",
							request = "launch",
							program = "${file}",
							args = function()
								return vim.split(vim.fn.input("args> "), " ")
							end,
						})
						require("mason-nvim-dap").default_setup(config)
					end,
				},
			})
		end,
	},
}
