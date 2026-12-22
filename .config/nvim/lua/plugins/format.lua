-- Formatar ao salvar: conform.nvim (https://github.com/stevearc/conform.nvim), o mesmo do LazyVim
-- Usa sempre o formatador DO PROJETO quando existe (ex.: prettier do node_modules),
-- para não gerar diff de formatação diferente do time.
vim.pack.add({ 'https://github.com/stevearc/conform.nvim' }, { confirm = false })

-- Formatadores instalados pelo Mason (o prettier vem do node_modules de cada projeto)
local registry = require('mason-registry')
registry.refresh(function()
  for _, name in ipairs({ 'goimports', 'stylua' }) do
    local ok, pkg = pcall(registry.get_package, name)
    if ok and not pkg:is_installed() then pkg:install() end
  end
end)

-- Prettier só roda se o projeto usa prettier (config ou dependência no package.json)
local function project_uses_prettier(self, ctx)
  if vim.fs.find({ '.prettierrc', '.prettierrc.json', '.prettierrc.js', '.prettierrc.cjs',
      '.prettierrc.yaml', '.prettierrc.yml', 'prettier.config.js', 'prettier.config.cjs' },
      { path = ctx.dirname, upward = true })[1] then
    return true
  end
  local pkg = vim.fs.find('package.json', { path = ctx.dirname, upward = true })[1]
  if not pkg then return false end
  local content = table.concat(vim.fn.readfile(pkg), '\n')
  return content:find('"prettier"') ~= nil
end

local web = { 'prettier' }

require('conform').setup({
  formatters_by_ft = {
    go = { 'goimports' },               -- gofmt + organiza imports
    javascript = web, javascriptreact = web,
    typescript = web, typescriptreact = web,
    json = web, jsonc = web, css = web, scss = web, html = web,
    yaml = web, markdown = web,
    python = { 'ruff_organize_imports', 'ruff_format' },
    lua = { 'stylua' },
    rust = { 'rustfmt' },
  },
  formatters = {
    prettier = { condition = project_uses_prettier },
  },
  -- Formata ao salvar (desligável com <leader>uf / <leader>uF)
  format_on_save = function(buf)
    if vim.g.autoformat == false or vim.b[buf].autoformat == false then return end
    return { timeout_ms = 3000, lsp_format = 'never' }
  end,
})

-- Liga/desliga a formatação ao salvar
vim.keymap.set('n', '<leader>uf', function()
  vim.b.autoformat = vim.b.autoformat == false
  vim.notify('Formatar ao salvar (este arquivo): ' .. (vim.b.autoformat == false and 'OFF' or 'ON'))
end, { desc = 'Liga/desliga formatar ao salvar (arquivo)' })
vim.keymap.set('n', '<leader>uF', function()
  vim.g.autoformat = vim.g.autoformat == false
  vim.notify('Formatar ao salvar (global): ' .. (vim.g.autoformat == false and 'OFF' or 'ON'))
end, { desc = 'Liga/desliga formatar ao salvar (global)' })

-- Formatar manualmente (também funciona com seleção)
vim.keymap.set({ 'n', 'x' }, '<leader>cf', function()
  require('conform').format({ async = true, lsp_format = 'never' })
end, { desc = 'Formatar' })

-- :ConformInfo mostra qual formatador vale para o arquivo atual
