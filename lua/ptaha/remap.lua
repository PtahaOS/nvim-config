vim.g.mapleader = " "
local map = vim.keymap.set

map("n", "<leader>e", vim.cmd.Oil)

map("v", "J", ":m'>+1<CR>gv=gv")
map("v", "K", ":m'<-2<CR>gv=gv")

map("n", "J", "mzJ`z")
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

map("n", "<leader>p", '"+p')

map("n", "<leader>y", '"+y')
map("v", "<leader>y", '"+y')
map("n", "<leader>Y", '"+Y')

map("n", "<leader>d", '"_d')
map("v", "<leader>d", '"_d')

--map("n", "<C-k>", "<cmd>cnext<CR>zz")
--map("n", "<C-j>", "<cmd>cprev<CR>zz")
map("n", "<leader>k", "<cmd>lnext<CR>zz")
map("n", "<leader>j", "<cmd>lprev<CR>zz")

map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
map("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

map("n", "<leader><leader>", function()
    vim.cmd("so")
end)

map("x", "<leader>p", [["_dP]])
map("x", "<", "<gv")
map("x", ">", ">gv")

map("n", "<leader>w", "<cmd>w<CR>")
map("n", "<leader>th", function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end)
