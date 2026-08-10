return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },

	config = function()
		local conform = require("conform")

		local prettier_filetypes = {
			"javascript",
			"javascriptreact",
			"typescript",
			"typescriptreact",
			"css",
			"html",
			"json",
			"yaml",
			"markdown",
		}

		local formatters_by_ft = {
			lua = { "stylua" },
			python = { "isort", "black" },
			go = { "goimports", "gofmt" },
		}

		for _, ft in ipairs(prettier_filetypes) do
			formatters_by_ft[ft] = { "prettier" }
		end

		conform.setup({
			formatters_by_ft = formatters_by_ft,

			formatters = {
				prettier = { prepend_args = { "--tab-width", "4" } },
				stylua = { prepend_args = { "--indent-width", "4" } },
				black = { prepend_args = { "--line-length", "88" } },
			},

			format_on_save = {
				lsp_fallback = true,
				timeout_ms = 1000,
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>mp", function()
			conform.format({
				lsp_fallback = true,
				timeout_ms = 1000,
			})
		end, { desc = "Format file or range" })
	end,
}
