-- Autocomplete: blink.cmp (https://github.com/saghen/blink.cmp), o mesmo do LazyVim
-- Sugestões do LSP, caminhos de arquivo, snippets e palavras do arquivo aberto.
vim.pack.add({
  'https://github.com/rafamadriz/friendly-snippets', -- snippets prontos (for, func, useEffect...)
  -- versão 1.x: baixa o binário pronto do buscador (não precisa compilar)
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1.*') },
}, { confirm = false })

require('blink.cmp').setup({
  -- Enter confirma, Ctrl-space abre, Ctrl-e fecha, Ctrl-n/p ou setas andam,
  -- Tab/Shift-Tab pulam entre os campos de um snippet
  keymap = { preset = 'enter' },

  completion = {
    accept = { auto_brackets = { enabled = true } },           -- coloca () ao aceitar função
    menu = { border = 'rounded', draw = { treesitter = { 'lsp' } } },
    documentation = { auto_show = true, auto_show_delay_ms = 200, window = { border = 'rounded' } },
    ghost_text = { enabled = true },                           -- prévia em cinza no texto
  },

  signature = { enabled = true, window = { border = 'rounded' } }, -- parâmetros ao digitar (

  sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },

  cmdline = { enabled = true }, -- também completa comandos no :
})
