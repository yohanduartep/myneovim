require("yohanduartep.set")
require("yohanduartep.remap")
require("yohanduartep.lazy_init")

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd
local yank_group = augroup("HighlightYank", {})

function R(name)
	require("plenary.reload").reload_module(name)
end

local python_path = vim.fn.trim(vim.fn.system("pipenv --py 2>/dev/null"))
if python_path == "" then
	python_path = vim.fn.trim(vim.fn.system("pyenv which python 2>/dev/null"))
end

if python_path == "" then
	if vim.fn.executable("/opt/homebrew/bin/python3") == 1 then
		python_path = "/opt/homebrew/bin/python3"
	elseif vim.fn.executable("/usr/bin/python3") == 1 then
		python_path = "/usr/bin/python3"
	else
		python_path = vim.fn.exepath("python3")
	end
end
vim.g.python3_host_prog = python_path

vim.filetype.add({
	extension = {
		templ = "templ",
		gowork = "gowork",
		gotmpl = "gotmpl",
	},
})

autocmd({ "FileType", "BufEnter", "BufWinEnter" }, {
	pattern = "markdown",
	callback = function(args)
		pcall(vim.treesitter.stop, args.buf)
	end,
})

autocmd("TextYankPost", {
	group = yank_group,
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({
			higroup = "IncSearch",
			timeout = 100,
		})
	end,
})

vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25

vim.cmd([[source ~/.config/nvim/lua/yohanduartep/lazy/colors.lua]])

if vim.g.vscode then
	local vscode = require("vscode")
	vim.keymap.set("n", "<leader>f", function()
		vscode.action("editor.action.formatDocument")
	end)
	vim.keymap.set("n", "<leader>w", function()
		vscode.action("workbench.action.files.save")
	end)
	vim.keymap.set("n", "<leader>q", function()
		vscode.action("workbench.action.closeActiveEditor")
	end)
	vim.keymap.set("n", "<leader>pv", function()
		vscode.action("workbench.action.closeActiveEditor")
	end)
	vim.keymap.set("n", "<C-p>", function()
		vscode.action("workbench.action.quickOpen")
	end)
	vim.keymap.set("n", "<leader>pf", function()
		vscode.action("workbench.action.quickOpen")
	end)
	vim.keymap.set("n", "<leader>ps", function()
		vscode.action("workbench.action.findInFiles")
	end)
	vim.keymap.set("n", "<leader>pws", function()
		vscode.action("workbench.action.findInFiles")
	end)
	vim.keymap.set("n", "<leader>tT", function()
		vscode.action("workbench.action.problems.focus")
	end)
	vim.keymap.set("n", "[t", function()
		vscode.action("editor.action.marker.prev")
	end)
	vim.keymap.set("n", "]t", function()
		vscode.action("editor.action.marker.next")
	end)
	vim.keymap.set("n", "<leader>zz", function()
		vscode.action("workbench.action.toggleZenMode")
	end)
	vim.keymap.set("n", "<leader>gs", function()
		vscode.action("workbench.view.scm")
	end)
	vim.keymap.set("n", "gi", function()
		vscode.action("editor.action.goToImplementation")
	end)
	vim.keymap.set("n", "gt", function()
		vscode.action("editor.action.goToTypeDefinition")
	end)
	vim.keymap.set("n", "K", function()
		vscode.action("editor.action.showHover")
	end)
	vim.keymap.set("n", "<leader>rn", function()
		vscode.action("editor.action.rename")
	end)
	vim.keymap.set("n", "<leader>ca", function()
		vscode.action("editor.action.quickFix")
	end)
	vim.keymap.set("n", "[d", function()
		vscode.action("editor.action.marker.prev")
	end)
	vim.keymap.set("n", "]d", function()
		vscode.action("editor.action.marker.next")
	end)
end
