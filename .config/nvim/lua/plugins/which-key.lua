-- Menu de atalhos: which-key (https://github.com/folke/which-key.nvim), o mesmo do LazyVim
-- Aperte Espaço (ou g, [, ], z...) e espere: aparece o que dá para fazer em seguida.
-- O texto de cada atalho vem do `desc` definido em cada arquivo de plugin.
vim.pack.add({ 'https://github.com/folke/which-key.nvim' }, { confirm = false })

local wk = require('which-key')
wk.setup({
  preset = 'helix', -- visual do LazyVim (janela no canto inferior direito)
  delay = 300,      -- ms esperando antes de mostrar o menu
})

-- Nomes dos grupos (como no LazyVim)
wk.add({
  { '<leader>b', group = 'abas (buffers)', expand = function() return require('which-key.extras').expand.buf() end },
  { '<leader>c', group = 'código' },
  { '<leader>f', group = 'arquivos' },
  { '<leader>g', group = 'git' },
  { '<leader>s', group = 'buscar' },
  { '<leader>u', group = 'liga/desliga' },
  { '[', group = 'anterior' },
  { ']', group = 'próximo' },
  { 'g', group = 'ir para' },
  { 'z', group = 'dobras / rolagem' },
})

vim.keymap.set('n', '<leader>?', function() wk.show({ global = false }) end, { desc = 'Atalhos deste arquivo' })
