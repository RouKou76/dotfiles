vim.g.mapleader = ","

local map = vim.keymap.set

-- Поиск
map({ "n", "v" }, "<space>", "/")
map({ "n", "v" }, "<C-space>", "?")
map("n", "<Esc>", ":nohlsearch<CR>")

-- Telescope
map("n", "<leader>ff", ":Telescope find_files<CR>")
map("n", "<leader>fg", ":Telescope live_grep<CR>")

-- Файловый менеджер
map("n", "<C-t>", ":NvimTreeToggle<CR>")

-- Системный буфер обмена
map({ "n", "v" }, "<C-y>", '"+y')

-- Прокрутка с центрированием
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
