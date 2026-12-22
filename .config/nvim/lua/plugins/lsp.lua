-- LSP: "inteligência" do código (ir para definição, referências, erros, renomear...)
--   mason.nvim     -> instala os servidores (:Mason para ver/gerenciar)
--   nvim-lspconfig -> só fornece a config pronta de cada servidor
--   o LSP em si é o nativo do Neovim (:h lsp)
vim.pack.add({
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/neovim/nvim-lspconfig',
}, { confirm = false })

require('mason').setup()

-- Servidores ativos. Nome do lspconfig = nome do pacote no Mason
local servers = {
  gopls = 'gopls',                                   -- Go
  vtsls = 'vtsls',                                   -- TypeScript/React (o mesmo do LazyVim)
  eslint = 'eslint-lsp',                             -- erros do ESLint dos frontends
  tailwindcss = 'tailwindcss-language-server',       -- classes do Tailwind
  jsonls = 'json-lsp',                               -- JSON
  yamlls = 'yaml-language-server',                   -- YAML
  pyright = 'pyright',                               -- Python (tipos, definição, referências)
  ruff = 'ruff',                                     -- Python (lint e formatação, rápido)
  lua_ls = 'lua-language-server',                    -- Lua (config do Neovim)
  rust_analyzer = false,                             -- Rust: usa o do rustup (~/.cargo/bin)
}

-- Instala pelo Mason o que estiver faltando (em segundo plano)
local registry = require('mason-registry')
registry.refresh(function()
  for _, pkg_name in pairs(servers) do
    if pkg_name then
      local ok, pkg = pcall(registry.get_package, pkg_name)
      if ok and not pkg:is_installed() then pkg:install() end
    end
  end
end)

-- Ajustes por servidor
vim.lsp.config('gopls', {
  settings = {
    gopls = {
      gofumpt = false,
      staticcheck = true,
      usePlaceholders = true,
      analyses = { unusedparams = true, nilness = true, unusedwrite = true },
      hints = { parameterNames = true, assignVariableTypes = true, compositeLiteralFields = true },
    },
  },
})

-- Python: o ruff cuida de lint/organizar imports; o pyright fica só com tipos/navegação
vim.lsp.config('pyright', {
  settings = {
    pyright = { disableOrganizeImports = true },
    python = { analysis = { ignore = { '*' } } }, -- erros de lint vêm do ruff
  },
})

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.lsp.enable(vim.tbl_keys(servers))

-- Como os erros/avisos aparecem
vim.diagnostic.config({
  virtual_text = { prefix = '●', spacing = 2 }, -- mensagem no fim da linha
  severity_sort = true,                          -- erros antes de avisos
  float = { border = 'rounded', source = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = ' ',
      [vim.diagnostic.severity.WARN] = ' ',
      [vim.diagnostic.severity.INFO] = ' ',
      [vim.diagnostic.severity.HINT] = ' ',
    },
  },
})

-- O Neovim 0.12 já cria grr/gri/grn/gra/grt. Removo para usar os atalhos do LazyVim
-- (gr = referências) sem esperar o timeout.
for _, lhs in ipairs({ 'grr', 'gri', 'grn', 'gra', 'grt', 'grx' }) do
  for _, mode in ipairs({ 'n', 'x' }) do pcall(vim.keymap.del, mode, lhs) end
end

-- Atalhos (iguais aos do LazyVim), só nos buffers com LSP
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local tb = require('telescope.builtin')
    local map = function(lhs, rhs, desc, mode)
      vim.keymap.set(mode or 'n', lhs, rhs, { buffer = args.buf, desc = desc })
    end
    map('gd', tb.lsp_definitions, 'Ir para definição')
    map('gr', tb.lsp_references, 'Referências')
    map('gI', tb.lsp_implementations, 'Ir para implementação')
    map('gy', tb.lsp_type_definitions, 'Ir para definição do tipo')
    map('gD', vim.lsp.buf.declaration, 'Ir para declaração')
    map('K', function() vim.lsp.buf.hover({ border = 'rounded' }) end, 'Documentação')
    map('gK', function() vim.lsp.buf.signature_help({ border = 'rounded' }) end, 'Assinatura da função')
    map('<leader>ca', vim.lsp.buf.code_action, 'Code action', { 'n', 'x' })
    map('<leader>cr', vim.lsp.buf.rename, 'Renomear')
    map('<leader>cd', vim.diagnostic.open_float, 'Erro da linha')
    map('<leader>ss', tb.lsp_document_symbols, 'Símbolos do arquivo')
    map('<leader>sS', tb.lsp_dynamic_workspace_symbols, 'Símbolos do projeto')
    map('<leader>sd', function() tb.diagnostics({ bufnr = 0 }) end, 'Erros do arquivo')
    map('<leader>sD', tb.diagnostics, 'Erros do projeto')
    map('<leader>uh', function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = args.buf }), { bufnr = args.buf })
    end, 'Liga/desliga dicas de tipo')
  end,
})
-- Nativos que continuam: ]d / [d (próximo/anterior erro), Ctrl-o / Ctrl-i (voltar/avançar)
