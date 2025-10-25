local root_files = {
	".luarc.json",
	".luarc.jsonc",
	".luacheckrc",
	".stylua.toml",
	"stylua.toml",
	"selene.toml",
	"selene.yml",
	".git",
}

return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"stevearc/conform.nvim",
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"hrsh7th/nvim-cmp",
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-path",
		"hrsh7th/cmp-cmdline",
		"L3MON4D3/LuaSnip",
		"saadparwaiz1/cmp_luasnip",
		"j-hui/fidget.nvim",
	},
	config = function()
		local lspconfig = require("lspconfig")
		local cmp = require("cmp")
		local cmp_lsp = require("cmp_nvim_lsp")
		local capabilities = cmp_lsp.default_capabilities(vim.lsp.protocol.make_client_capabilities())

		-- Conform setup
		require("conform").setup({ formatters_by_ft = {} })

		-- Fidget setup
		require("fidget").setup({})

		-- CMP setup
		cmp.setup({
			snippet = {
				expand = function(args)
					require("luasnip").lsp_expand(args.body)
				end,
			},
			mapping = cmp.mapping.preset.insert({
				["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),
				["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
				["<C-y>"] = cmp.mapping.confirm({ select = true }),
				["<C-Space>"] = cmp.mapping.complete(),
			}),
			sources = cmp.config.sources({
				{ name = "copilot", group_index = 2 },
				{ name = "nvim_lsp" },
				{ name = "luasnip" },
			}, { { name = "buffer" } }),
		})

		-- LSP on_attach
		local on_attach = function(client, bufnr)
			local opts = { buffer = bufnr, silent = true }
			local keymaps = {
				{ "n", "gd", "<cmd>Telescope lsp_definitions<CR>", "Go to definition" },
				{ "n", "gD", vim.lsp.buf.declaration, "Go to declaration" },
				{ "n", "gi", "<cmd>Telescope lsp_implementations<CR>", "Go to implementation" },
				{ "n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", "Type definitions" },
				{ "n", "K", vim.lsp.buf.hover, "Hover docs" },
				{ "n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol" },
				{ "n", "<leader>ca", vim.lsp.buf.code_action, "Code actions" },
				{ "n", "<leader>d", vim.diagnostic.open_float, "Line diagnostic" },
				{ "n", "[d", vim.diagnostic.goto_prev, "Prev diagnostic" },
				{ "n", "]d", vim.diagnostic.goto_next, "Next diagnostic" },
			}
			for _, map in ipairs(keymaps) do
				local mode, lhs, rhs, desc = unpack(map)
				vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", opts, { desc = desc }))
			end
		end

		-- Mason setup
		local mason = require("mason")
		local mason_lsp = require("mason-lspconfig")
		mason.setup()
		mason_lsp.setup({
			ensure_installed = { "lua_ls", "rust_analyzer", "gopls", "zls" },
			handlers = {
				-- Default handler
				function(server_name)
					lspconfig[server_name].setup({
						capabilities = capabilities,
						on_attach = on_attach,
					})
				end,
				-- Lua custom
				lua_ls = function()
					lspconfig.lua_ls.setup({
						capabilities = capabilities,
						on_attach = on_attach,
						settings = {
							Lua = {
								format = {
									enable = true,
									defaultConfig = { indent_style = "space", indent_size = 2 },
								},
							},
						},
					})
				end,
				-- Zig custom
				zls = function()
					lspconfig.zls.setup({
						capabilities = capabilities,
						on_attach = on_attach,
						root_dir = lspconfig.util.root_pattern(".git", "build.zig", "zls.json"),
						settings = { zls = { enable_inlay_hints = true, enable_snippets = true, warn_style = true } },
					})
					vim.g.zig_fmt_parse_errors = 0
					vim.g.zig_fmt_autosave = 0
				end,
			},
		})

		-- JDTLS setup (Java)
		local home = os.getenv("HOME")
		local jdtls_path = home .. "/.local/share/nvim/mason/packages/jdtls"
		local launcher_jar = jdtls_path .. "/plugins/org.eclipse.equinox.launcher_1.6.400.v20210924-0641.jar"
		local workspace_dir = home .. "/.local/share/eclipse-workspace"
		local config_dir = jdtls_path .. "/config_linux"
		if vim.loop.os_uname().sysname == "Darwin" then
			config_dir = jdtls_path .. "/config_mac"
		end

		local java_root = vim.fs.find({ ".git", "pom.xml", "build.gradle" }, { upward = true })[1]
		if java_root then
			lspconfig.jdtls.setup({
				cmd = {
					"java",
					"-Declipse.application=org.eclipse.jdt.ls.core.id1",
					"-Dosgi.bundles.defaultStartLevel=4",
					"-Declipse.product=org.eclipse.jdt.ls.core.product",
					"-Dlog.level=ALL",
					"-Xmx1G",
					"-jar",
					launcher_jar,
					"-configuration",
					config_dir,
					"-data",
					workspace_dir,
				},
				root_dir = vim.fs.dirname(java_root),
				capabilities = capabilities,
				on_attach = on_attach,
			})
		end

		-- Diagnostics
		vim.diagnostic.config({
			float = {
				focusable = false,
				style = "minimal",
				border = "rounded",
				source = "always",
				header = "",
				prefix = "",
			},
		})
	end,
}
