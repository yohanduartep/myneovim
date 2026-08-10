vim.g.mapleader = " "
local map = vim.keymap.set

map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")
map("n", "<C-j>", "<cmd>cprev<CR>zz")
map("n", "<C-k>", "<cmd>cnext<CR>zz")
map("n", "<CR>", '@="m`o<C-V><Esc>``"<CR>')
map("n", "<S-CR>", '@="m`O<C-V><Esc>``"<CR>')

map("n", "<leader><leader>", function()
	vim.cmd("so")
end)

map("n", "<leader>Y", [["+Y]])
map("n", "<leader>f", function()
	require("conform").format({ bufnr = 0 })
end)

map("n", "<leader>j", "<cmd>lprev<CR>zz")
map("n", "<leader>k", "<cmd>lnext<CR>zz")
map("n", "<leader>pv", "<cmd>q<CR>")
map("n", "<leader>q", "<cmd>bd<CR>")
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
map("n", "<leader>w", "<cmd>w<CR>")
map("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })
map("n", "<leader>zig", "<cmd>LspRestart<CR>")

map("n", "=ap", "ma=ap'a")
map("n", "J", "mzJ`z")
map("n", "N", "Nzzzv")
map("n", "Q", "<nop>")
map("n", "n", "nzzzv")

map("v", "<C-s>", ":sort<CR>")
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")
map("v", "<leader>p", [["_dP]])

map({ "n", "v" }, "<leader>d", '"_d')
map({ "n", "v" }, "<leader>y", [["+y]])

map("n", "<leader>tf", "<Plug>PlenaryTestFile")
