return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
		{ "folke/neodev.nvim", opts = {} },
	},

	config = function()
		local mason_lspconfig = require("mason-lspconfig")
		local cmp_lsp = require("cmp_nvim_lsp")
		local keymap = vim.keymap

		-- === Keymaps ===
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(ev)
				local opts = { buffer = ev.buf, silent = true }

				local mappings = {
					{ "n", "gR", "<cmd>Telescope<CR>", "Show LSP references" },
					{ "n", "gD", vim.lsp.buf.declaration, "Go to declaration" },
					{ "n", "gd", "<cmd>Telescope lsp_definitions<CR>", "Show LSP definitions" },
					{ "n", "gi", "<cmd>Telescope lsp_implementations<CR>", "Show LSP implementations" },
					{ "n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", "Show LSP type definitions" },
					{ { "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "See available code actions" },
					{ "n", "<leader>rn", vim.lsp.buf.rename, "Smart rename" },
					{ "n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", "Show buffer diagnostics" },
					{ "n", "<leader>d", vim.diagnostic.open_float, "Show line diagnostics" },
					{ "n", "[d", vim.diagnostic.goto_prev, "Show prev diagnostic" },
					{ "n", "]d", vim.diagnostic.goto_next, "Show next diagnostic" },
					{ "n", "K", vim.lsp.buf.hover, "Show documentation under cursor" },
					{ "n", "<leader>rs", ":LspRestart<CR>", "Restart LSP" },
				}

				for _, map in ipairs(mappings) do
					local mode, lhs, rhs, desc = unpack(map)
					opts.desc = desc
					keymap.set(mode, lhs, rhs, opts)
				end
			end,
		})

		-- === Common setup ===
		local capabilities = vim.lsp.protocol.make_client_capabilities()
		capabilities.workspace.didChangeWatchedFiles.dynamicRegistration = true
		-- local capabilities = cmp_lsp.default_capabilities()
		local on_attach = function(_, _) end

		-- === Servers ===
		local servers = {
			bashls = {},
			cssls = {},
			ts_ls = {},
			html = {},
			pyright = {},
			gopls = {},
			lua_ls = {
				settings = {
					Lua = {
						format = {
							enable = true,
							defaultConfig = {
								indent_style = "tab",
								indent_size = "4",
							},
						},
					},
				},
			},
		}

		-- === Register servers using new API ===
		for name, config in pairs(servers) do
			vim.lsp.config[name] = vim.tbl_deep_extend("force", config, {
				capabilities = capabilities,
				on_attach = on_attach,
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = name:gsub("_ls", ""),
				callback = function()
					vim.lsp.start(vim.lsp.config[name])
				end,
			})
		end

		-- === Java (JDTLS) special case ===
		local home = os.getenv("HOME")
		local workspace_dir = home .. "/.local/share/eclipse-workspace"
		local jdtls_path = home .. "/.local/share/nvim/mason/packages/jdtls"
		local launcher_jar = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")
		local config_dir = jdtls_path .. "/config_linux"
		if vim.loop.os_uname().sysname == "Darwin" then
			config_dir = jdtls_path .. "/config_mac"
		end

		local root_files = { ".git", "pom.xml", "build.gradle" }
		local root_dir = vim.fs.root(0, root_files)

		if root_dir then
			vim.lsp.config.jdtls = {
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
				root_dir = root_dir,
				capabilities = capabilities,
				on_attach = on_attach,
			}

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "java",
				callback = function()
					vim.lsp.start(vim.lsp.config.jdtls)
				end,
			})
		end
	end,
}
