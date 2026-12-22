-- Treesitter: entende a estrutura do código -> cores melhores e indentação
-- (https://github.com/nvim-treesitter/nvim-treesitter, branch main)
-- Precisa do CLI `tree-sitter` e de um compilador C (gcc) para instalar os parsers.
vim.pack.add({
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
}, { confirm = false })

-- Parsers (linguagens). Instala em segundo plano só os que faltam.
require('nvim-treesitter').install({
  -- Go (backend)
  'go', 'gomod', 'gosum', 'gowork',
  -- Frontend (React/TypeScript)
  'typescript', 'tsx', 'javascript', 'jsdoc', 'html', 'css',
  -- Dados e infra
  'sql', 'json', 'yaml', 'toml', 'dockerfile', 'make', 'bash', 'fish',
  -- Git
  'gitcommit', 'git_rebase', 'gitignore', 'diff',
  -- Docs e Neovim
  'markdown', 'markdown_inline', 'lua', 'luadoc', 'vim', 'vimdoc', 'query', 'regex',
  -- Scripts
  'python',
  -- Projetos pessoais
  'rust', 'php',
})

-- Liga cores e indentação do treesitter em todo arquivo que tem parser
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
