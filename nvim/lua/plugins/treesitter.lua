require('nvim-treesitter.configs').setup({
  ensure_installed = { 'javascript', 'typescript', 'python', 'go', 'rust', 'lua', 'html', 'css', 'pascal' },
  highlight = { enable = true },
})
