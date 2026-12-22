-- Git: marcas na margem (mini.diff), diff completo (codediff.nvim) e lazygit
vim.pack.add({
  'https://github.com/nvim-mini/mini.diff',
  'https://github.com/esmuellert/codediff.nvim',
}, { confirm = false })

local map = function(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { desc = desc }) end
local function root() return vim.fs.root(0, '.git') or vim.fn.getcwd() end

-- ---------------------------------------------------------------------------
-- mini.diff: marca na margem as linhas adicionadas/alteradas/removidas
--   gh  = aplicar (stage) trecho     gH = desfazer trecho (volta ao do git)
--   ghgh / gHgh = no trecho sob o cursor    [h ]h = trecho anterior/próximo
-- ---------------------------------------------------------------------------
require('mini.diff').setup({
  view = {
    style = 'sign',
    signs = { add = '▎', change = '▎', delete = '' },
  },
})
map('<leader>go', function() require('mini.diff').toggle_overlay(0) end, 'Mostrar/esconder diff na linha')

-- ---------------------------------------------------------------------------
-- codediff.nvim: diff lado a lado, estilo VS Code
--   Dentro do diff: ]c [c trecho, ]f [f arquivo, - stage do arquivo, q fecha, g? ajuda
-- ---------------------------------------------------------------------------
require('codediff').setup({})

-- Branch padrão do repositório (main/master/staging...), pelo origin/HEAD
local function default_branch()
  local out = vim.fn.systemlist({ 'git', '-C', root(), 'symbolic-ref', '--short', 'refs/remotes/origin/HEAD' })
  if vim.v.shell_error == 0 and out[1] then return (out[1]:gsub('^origin/', '')) end
  return 'main'
end

map('<leader>gd', '<cmd>CodeDiff<cr>', 'Diff das mudanças (não commitadas)')
map('<leader>gD', '<cmd>CodeDiff file HEAD<cr>', 'Diff do arquivo atual vs HEAD')
map('<leader>gh', '<cmd>CodeDiff history %<cr>', 'Histórico do arquivo atual')
map('<leader>gH', '<cmd>CodeDiff history<cr>', 'Histórico do repositório')
map('<leader>gb', function()
  vim.ui.input({ prompt = 'Comparar com a branch: ', default = default_branch() }, function(branch)
    if branch and branch ~= '' then vim.cmd('CodeDiff ' .. branch .. '...') end
  end)
end, 'Diff da branch atual vs outra (como num PR)')

-- ---------------------------------------------------------------------------
-- lazygit em janela flutuante (sem plugin: terminal nativo do Neovim)
-- ---------------------------------------------------------------------------
local function lazygit(args, cwd)
  local buf = vim.api.nvim_create_buf(false, true)
  local w, h = math.floor(vim.o.columns * 0.9), math.floor(vim.o.lines * 0.9)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = 'editor', style = 'minimal', border = 'rounded',
    width = w, height = h,
    col = math.floor((vim.o.columns - w) / 2), row = math.floor((vim.o.lines - h) / 2),
  })
  vim.fn.jobstart(vim.list_extend({ 'lazygit' }, args or {}), {
    term = true,
    cwd = cwd or root(),
    on_exit = function()
      if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, true) end
      if vim.api.nvim_buf_is_valid(buf) then vim.api.nvim_buf_delete(buf, { force = true }) end
      vim.cmd.checktime() -- recarrega arquivos que o lazygit mudou (checkout, stash...)
    end,
  })
  vim.cmd.startinsert()
end

map('<leader>gg', function() lazygit() end, 'Lazygit (raiz do projeto)')
map('<leader>gG', function() lazygit(nil, vim.fn.getcwd()) end, 'Lazygit (pasta atual)')
map('<leader>gf', function() lazygit({ '-f', vim.fn.expand('%:p') }) end, 'Lazygit: histórico do arquivo')
map('<leader>gl', function() lazygit({ 'log' }) end, 'Lazygit: log')
