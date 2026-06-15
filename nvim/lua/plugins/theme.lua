require('nightfox').setup({
  options = {
    transparent = true,
    dim_inactive = false,
  },
})

vim.cmd("colorscheme carbonfox")

-- Кастомные цвета
vim.api.nvim_set_hl(0, "Comment",        { fg = "#8ec07c", ctermfg = "lightgreen" })
vim.api.nvim_set_hl(0, "Visual",         { bg = "#264e36", fg = "#e8f5e9", ctermbg = "darkgreen", ctermfg = "white" })
vim.api.nvim_set_hl(0, "WinSeparator",   { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "none" })
