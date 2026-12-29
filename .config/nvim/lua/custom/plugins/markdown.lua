-- Markdown rendering + live preview
-- NOTE: nvim-treesitter and mini.nvim (which provides mini.icons) are
-- already installed by the main init.lua, so they don't need to be
-- installed again here.

vim.pack.add { 'https://github.com/MeanderingProgrammer/render-markdown.nvim' }
require('render-markdown').setup {}

vim.pack.add { 'https://github.com/iamcco/markdown-preview.nvim' }

-- markdown-preview.nvim precisa deste passo de build depois de instalado/atualizado
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    if ev.data.spec.name == 'markdown-preview.nvim' and (ev.data.kind == 'install' or ev.data.kind == 'update') then
      vim.fn['mkdp#util#install']()
    end
  end,
})

vim.keymap.set('n', '<leader>mp', '<cmd>MarkdownPreviewToggle<CR>', { desc = '[M]arkdown [P]review' })