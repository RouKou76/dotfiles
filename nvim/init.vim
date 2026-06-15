" ===========================
" Плагины
" ===========================
call plug#begin()

Plug 'nvim-tree/nvim-web-devicons'
Plug 'nvim-lualine/lualine.nvim'
Plug 'nvim-tree/nvim-tree.lua'

Plug 'EdenEast/nightfox.nvim'

Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim', {'branch': '0.1.x'}
Plug 'nvim-treesitter/nvim-treesitter', {'branch': 'master', 'do': ':TSUpdate'}
Plug 'windwp/nvim-autopairs'
Plug 'lukas-reineke/indent-blankline.nvim'

Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'L3MON4D3/LuaSnip'
Plug 'saadparwaiz1/cmp_luasnip'

call plug#end()

" ===========================
" Подключение Lua-модулей
" ===========================
lua require('config.options')
lua require('config.keymaps')

lua require('plugins.theme')
lua require('plugins.lualine')
lua require('plugins.nvim-tree')
lua require('plugins.treesitter')
lua require('plugins.autopairs')
lua require('plugins.blankline')
lua require('plugins.cmp')
