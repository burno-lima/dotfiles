-- Tema: solarized-osaka (https://github.com/craftzdog/solarized-osaka.nvim)
vim.pack.add({ 'https://github.com/craftzdog/solarized-osaka.nvim' }, { confirm = false })

require('solarized-osaka').setup({
  transparent = true, -- true = usa o fundo do terminal
})

vim.cmd.colorscheme('solarized-osaka')
