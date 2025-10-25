require("yohansan1.set")
require("yohansan1.remap")
require("yohansan1.lazy_init")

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
	},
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
vim.g.loaded_node_provider = 0

vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25

vim.cmd([[source ~/.config/nvim/lua/yohansan1/lazy/colors.lua]])
