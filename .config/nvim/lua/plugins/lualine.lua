-- Statusline: lualine (https://github.com/nvim-lualine/lualine.nvim)
vim.pack.add({
  'https://github.com/nvim-tree/nvim-web-devicons', -- ícones (precisa de Nerd Font no terminal)
  'https://github.com/nvim-lualine/lualine.nvim',
}, { confirm = false })

vim.o.showmode = false -- o lualine já mostra o modo (NORMAL, INSERT...)

require('lualine').setup({
  options = {
    theme = 'solarized-osaka', -- tema que vem junto com o solarized-osaka
    globalstatus = true,       -- uma statusline só, embaixo de tudo
  },
  sections = {
    lualine_b = {
      'branch',
      { -- linhas adicionadas/alteradas/removidas, vindas do mini.diff
        'diff',
        source = function()
          local s = vim.b.minidiff_summary
          return s and { added = s.add, modified = s.change, removed = s.delete }
        end,
      },
      'diagnostics',
    },
  },
})
