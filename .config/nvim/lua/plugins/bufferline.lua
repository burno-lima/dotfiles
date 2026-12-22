-- Abas: bufferline (https://github.com/akinsho/bufferline.nvim), o mesmo do LazyVim
-- Cada aba é um arquivo aberto (buffer).
vim.pack.add({
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/akinsho/bufferline.nvim',
}, { confirm = false })

local bufferline = require('bufferline')

-- Fecha o arquivo sem fechar a janela (vai para o anterior antes)
local function bufdelete(buf)
  buf = (buf == nil or buf == 0) and vim.api.nvim_get_current_buf() or buf
  if vim.bo[buf].modified then
    local choice = vim.fn.confirm('Salvar mudanças em ' .. vim.fn.bufname(buf) .. '?', '&Sim\n&Não\n&Cancelar')
    if choice == 1 then vim.api.nvim_buf_call(buf, vim.cmd.write)
    elseif choice ~= 2 then return end
  end
  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    vim.api.nvim_win_call(win, function()
      local alt = vim.fn.bufnr('#')
      if alt ~= -1 and alt ~= buf and vim.fn.buflisted(alt) == 1 then vim.cmd.buffer(alt)
      else pcall(vim.cmd.bprevious) end
      if vim.api.nvim_get_current_buf() == buf then vim.cmd.enew() end
    end)
  end
  if vim.api.nvim_buf_is_valid(buf) then pcall(vim.api.nvim_buf_delete, buf, { force = true }) end
end

bufferline.setup({
  options = {
    close_command = bufdelete,
    right_mouse_command = bufdelete,
    diagnostics = 'nvim_lsp',        -- ícone de erro/aviso na aba
    always_show_bufferline = false,  -- só aparece com 2+ arquivos abertos
    diagnostics_indicator = function(_, _, diag)
      local s = {}
      if diag.error then s[#s + 1] = ' ' .. diag.error end
      if diag.warning then s[#s + 1] = ' ' .. diag.warning end
      return table.concat(s, ' ')
    end,
  },
})

local map = function(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { desc = desc }) end
map('<S-h>', '<cmd>BufferLineCyclePrev<cr>', 'Aba anterior')
map('<S-l>', '<cmd>BufferLineCycleNext<cr>', 'Próxima aba')
map('[b', '<cmd>BufferLineCyclePrev<cr>', 'Aba anterior')
map(']b', '<cmd>BufferLineCycleNext<cr>', 'Próxima aba')
map('[B', '<cmd>BufferLineMovePrev<cr>', 'Mover aba para a esquerda')
map(']B', '<cmd>BufferLineMoveNext<cr>', 'Mover aba para a direita')
map('<leader>bb', '<cmd>e #<cr>', 'Voltar para o arquivo anterior')
map('<leader>bd', function() bufdelete(0) end, 'Fechar aba')
map('<leader>bo', function()
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if b ~= vim.api.nvim_get_current_buf() and vim.bo[b].buflisted then bufdelete(b) end
  end
end, 'Fechar as outras abas')
map('<leader>bp', '<cmd>BufferLineTogglePin<cr>', 'Fixar/desafixar aba')
map('<leader>bP', '<cmd>BufferLineGroupClose ungrouped<cr>', 'Fechar abas não fixadas')
map('<leader>bl', '<cmd>BufferLineCloseLeft<cr>', 'Fechar abas à esquerda')
map('<leader>br', '<cmd>BufferLineCloseRight<cr>', 'Fechar abas à direita')
