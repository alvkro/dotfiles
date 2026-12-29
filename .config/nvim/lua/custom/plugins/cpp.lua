-- C/C++ extras
--
-- NOTE: clangd agora é configurado diretamente no init.lua principal
-- (SECTION 6: LSP -> tabela `servers.clangd`), usando o LSP nativo do
-- Neovim (vim.lsp.config / vim.lsp.enable) + Mason, em vez do antigo
-- plugin nvim-lspconfig. Não é preciso configurar mais nada aqui para o
-- clangd funcionar -- basta que `clangd = { ... }` esteja descomentado lá
-- (e que o binário `clangd` seja instalado/atualizado pelo Mason: `:Mason`).
--
-- Este arquivo só garante que o parser Treesitter de C++ seja instalado
-- de antemão. Isso é opcional: mesmo sem isso, o parser correto já é
-- instalado automaticamente na primeira vez que você abrir um arquivo
-- .cpp, graças ao autocomando FileType que já existe no init.lua (SECTION 9).

require('nvim-treesitter').install { 'cpp' }