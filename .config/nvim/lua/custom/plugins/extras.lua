-- Extras: zen-mode + lualine
-- NOTE: your main init.lua already sets up 'mini.statusline' (SECTION 4).
-- Installing lualine here will replace it as your statusline, since both
-- plugins try to control the same area. That's fine if it's intentional,
-- but if you actually want mini.statusline, remove the lualine block below.

vim.pack.add { 'https://github.com/folke/zen-mode.nvim' }
require('zen-mode').setup {
  window = { width = 0.85 },
}
vim.keymap.set('n', '<leader>z', '<cmd>ZenMode<CR>', { desc = '[Z]en mode' })

vim.pack.add { 'https://github.com/nvim-lualine/lualine.nvim' }
require('lualine').setup {
  options = { theme = 'tokyonight' },
}