-- Neo-tree: file explorer sidebar
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = 'v3.x' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons', -- Fornece os ícones dos ficheiros
  'https://github.com/MunifTanjim/nui.nvim',
}

require('neo-tree').setup {
  filesystem = {
    -- Interceta o comando de abrir um diretório e utiliza o Neo-tree em vez do netrw
    hijack_netrw_behavior = 'open_default',
    window = {
      position = 'left',
      width = 20,
    },
  },
}

-- Criação de um atalho (Keymap) para alternar a visibilidade da barra lateral
vim.keymap.set('n', '<leader>e', ':Neotree toggle left<CR>', {
  desc = 'Alternar explorador de ficheiros',
  silent = true,
})

-- O "hijack" acima nem sempre pega a PRIMEIRA pasta aberta via `nvim .`
-- (é uma corrida entre o netrw e o Neo-tree no arranque). Como reforço,
-- se o netrw feio ainda aparecer no início, troca ele pelo Neo-tree na hora.
vim.api.nvim_create_autocmd('VimEnter', {
  once = true,
  callback = function()
    if vim.bo.filetype == 'netrw' then
      local dir = vim.fn.expand '%:p'
      vim.cmd 'bwipeout'
      require('neo-tree.command').execute {
        action = 'show',
        source = 'filesystem',
        position = 'left',
        dir = dir,
      }
    end
  end,
})