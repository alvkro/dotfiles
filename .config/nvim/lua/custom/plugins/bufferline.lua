-- Bufferline: mostra os arquivos abertos como abas no topo da tela
-- https://github.com/akinsho/bufferline.nvim

vim.pack.add { 'https://github.com/akinsho/bufferline.nvim' }

require('bufferline').setup {
  options = {
    mode = 'buffers', -- uma aba por arquivo aberto
    diagnostics = 'nvim_lsp', -- mostra erros/avisos do LSP na aba
    show_buffer_close_icons = true,
    show_close_icon = false,
    always_show_bufferline = true,
  },
}

-- Navegação entre abas
vim.keymap.set('n', '<S-l>', '<cmd>BufferLineCycleNext<CR>', { desc = 'Próxima aba' })
vim.keymap.set('n', '<S-h>', '<cmd>BufferLineCyclePrev<CR>', { desc = 'Aba anterior' })
vim.keymap.set('n', '<leader>bp', '<cmd>BufferLinePick<CR>', { desc = '[B]uffer [P]ick (pular direto pra uma aba)' })
vim.keymap.set('n', '<leader>bd', '<cmd>bdelete<CR>', { desc = '[B]uffer [D]elete (fechar aba atual)' })