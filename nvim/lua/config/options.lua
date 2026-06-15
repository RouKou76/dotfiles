local opt = vim.opt

-- Кодировка
opt.encoding = "utf-8"
opt.fileencodings = "utf-8"

-- Отображение
opt.relativenumber = true
opt.number = true
opt.numberwidth = 1
opt.scrolloff = 5
opt.background = "dark"
opt.termguicolors = true
opt.ruler = true
opt.wrap = false

-- Табуляция
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.smarttab = true
opt.smartindent = true

-- Поиск
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- Прочее
opt.compatible = false
opt.backspace = "indent,eol,start"
opt.mouse = "a"
opt.modelines = 0
opt.completeopt = "menu,menuone,noselect"
opt.shortmess:append("c")

-- Русская раскладка
opt.langmap = "ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz"

vim.cmd("filetype plugin indent on")
vim.cmd("syntax on")
