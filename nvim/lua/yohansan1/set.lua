vim.g.mapleader = " "

vim.opt.autoread = true
vim.opt.backup = false
vim.opt.swapfile = false
vim.opt.undofile = true

local undodir = vim.fn.expand("~/.vim/undodir")
if vim.fn.isdirectory(undodir) == 0 then
	vim.fn.mkdir(undodir, "p")
end
vim.opt.undodir = undodir

vim.opt.termguicolors = true
vim.opt.lazyredraw = true
vim.opt.timeoutlen = 300
vim.opt.updatetime = 50
vim.opt.scrolloff = 10
vim.opt.colorcolumn = "90"
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true

vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.completeopt = { "menu", "menuone", "noselect" }

vim.opt.isfname:append("@-@")
vim.opt.signcolumn = "yes"
vim.opt.wrap = true
vim.opt.breakindent = true
vim.opt.linebreak = true
