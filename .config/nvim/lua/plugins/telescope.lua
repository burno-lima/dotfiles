-- Navegação: telescope (https://github.com/nvim-telescope/telescope.nvim)
-- Atalhos seguem os do LazyVim. Usa o `rg` (ripgrep) para buscar.
vim.pack.add({
  'https://github.com/nvim-lua/plenary.nvim', -- dependência do telescope
  'https://github.com/nvim-telescope/telescope.nvim',
}, { confirm = false })

require('telescope').setup({
  defaults = {
    sorting_strategy = 'ascending',            -- resultados de cima pra baixo
    layout_config = { prompt_position = 'top' }, -- campo de busca no topo
  },
})

local tb = require('telescope.builtin')

-- Raiz do projeto: pasta com .git subindo a partir do arquivo atual (senão, a pasta atual)
local function root()
  return vim.fs.root(0, '.git') or vim.fn.getcwd()
end
local function at_root(fn, opts)
  return function() fn(vim.tbl_extend('force', { cwd = root() }, opts or {})) end
end

local map = function(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { desc = desc }) end

-- Arquivos
map('<leader><leader>', at_root(tb.find_files), 'Buscar arquivos (raiz)')
map('<leader>ff', at_root(tb.find_files), 'Buscar arquivos (raiz)')
map('<leader>fF', tb.find_files, 'Buscar arquivos (pasta atual)')
map('<leader>fh', at_root(tb.find_files, { hidden = true, no_ignore = true }), 'Buscar arquivos (incl. ocultos/ignorados)')
map('<leader>fg', function()
  -- Fora de um repositório git, cai na busca normal em vez de dar erro
  if vim.fs.root(0, '.git') then tb.git_files({ cwd = root() }) else tb.find_files({ cwd = root() }) end
end, 'Buscar arquivos do git')
map('<leader>fr', tb.oldfiles, 'Arquivos recentes')
map('<leader>fb', tb.buffers, 'Buffers abertos')
map('<leader>,', tb.buffers, 'Buffers abertos')

-- Texto
map('<leader>/', at_root(tb.live_grep), 'Buscar texto (raiz)')
map('<leader>sg', at_root(tb.live_grep), 'Buscar texto (raiz)')
map('<leader>sG', tb.live_grep, 'Buscar texto (pasta atual)')
map('<leader>sw', at_root(tb.grep_string), 'Buscar palavra sob o cursor')
map('<leader>sb', tb.current_buffer_fuzzy_find, 'Buscar no arquivo atual')

-- Outros
map('<leader>sr', tb.resume, 'Reabrir última busca')
map('<leader>sk', tb.keymaps, 'Atalhos')
map('<leader>sh', tb.help_tags, 'Ajuda do Neovim')
map('<leader>:', tb.command_history, 'Histórico de comandos')
