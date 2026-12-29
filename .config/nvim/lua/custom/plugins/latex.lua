-- LaTeX support via vimtex
-- https://github.com/lervag/vimtex

-- vimtex lê estas variáveis quando o plugin é carregado, por isso são
-- definidas ANTES de vim.pack.add (equivalente ao antigo `init = function()`)
vim.g.vimtex_view_method = 'zathura'
vim.g.vimtex_quickfix_mode = 0
vim.g.tex_flavor = 'latex'
vim.g.vimtex_compiler_method = 'latexmk'

vim.pack.add { 'https://github.com/lervag/vimtex' }