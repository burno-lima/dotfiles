-- ============================================================================
-- Config do Neovim, construída do zero, um passo de cada vez.
-- ============================================================================

-- Tecla líder: Espaço (precisa vir ANTES de qualquer atalho/plugin)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Opções básicas (número de linha, clipboard, indentação, busca...)
require('config.options')

-- Plugins: um arquivo por plugin em lua/plugins/, carregados NESTA ordem
-- (alguns dependem de outros: ex. format usa o Mason, que é configurado no lsp)
for _, name in ipairs({
  'colorscheme', -- tema primeiro, para o resto já nascer com as cores certas
  'lualine',     -- statusline
  'bufferline',  -- abas
  'telescope',   -- busca de arquivos/texto
  'treesitter',  -- cores/estrutura do código
  'lsp',         -- Mason + servidores de linguagem
  'completion',  -- autocomplete
  'format',      -- formatar ao salvar (usa o Mason)
  'git',         -- mini.diff, codediff, lazygit
  'which-key',   -- menu de atalhos (por último: só dá nome aos grupos)
}) do
  require('plugins.' .. name)
end
