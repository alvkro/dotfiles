-- Colorscheme: Catppuccin (Mocha)
-- https://github.com/catppuccin/nvim
--
-- Substitui o tokyonight-night que vem ativado por padrão no init.lua
-- principal -- como este arquivo carrega depois, o vim.cmd.colorscheme
-- daqui é quem prevalece no final.

vim.pack.add { 'https://github.com/catppuccin/nvim' }

require('catppuccin').setup {
  flavour = 'mocha', -- opções: latte (claro), frappe, macchiato, mocha (mais escuro/vivo)
  transparent_background = false,
  term_colors = true,
  styles = {
    comments = { 'italic' },
    keywords = { 'italic' },
  },
  integrations = {
    neotree = true,
    treesitter = true,
    native_lsp = { enabled = true },
    gitsigns = true,
    mason = true,
    which_key = true,
    bufferline = true,
  },
}

vim.cmd.colorscheme 'catppuccin'

vim.pack.add { 'https://github.com/bjarneo/ash.nvim' }

vim.cmd.colorscheme 'ash'
