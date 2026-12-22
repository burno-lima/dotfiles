-- Opções básicas (parecidas com as do LazyVim). Ajuda: :h '<opção>'  ex.: :h 'scrolloff'
local o = vim.opt

-- Números e visual
o.number = true          -- número da linha
o.relativenumber = true  -- distância até o cursor (facilita pular: 5j, 12k)
o.cursorline = true      -- destaca a linha do cursor
o.signcolumn = 'yes'     -- coluna de sinais fixa (git/erros), o texto não "pula"
o.termguicolors = true   -- cores completas no terminal
o.wrap = false           -- linha longa não quebra
o.scrolloff = 8          -- sempre 8 linhas de contexto acima/abaixo do cursor
o.sidescrolloff = 8
o.laststatus = 3         -- uma statusline só
o.pumheight = 10         -- menu de autocomplete com no máx. 10 itens
o.confirm = true         -- ao sair com arquivo não salvo, pergunta em vez de dar erro

-- Mouse e clipboard
o.mouse = 'a'                -- mouse funciona em tudo
o.clipboard = 'unnamedplus'  -- y/p usam o clipboard do sistema

-- Indentação
o.expandtab = true    -- Tab vira espaços
o.shiftwidth = 4      -- tamanho do recuo (>>, <<, auto-indent)
o.tabstop = 4         -- um Tab aparece como 4 espaços
o.softtabstop = 4
o.smartindent = true  -- indenta sozinho ao abrir linha nova
o.shiftround = true   -- >> e << arredondam para múltiplos de shiftwidth

-- Busca
o.ignorecase = true   -- ignora maiúscula/minúscula...
o.smartcase = true    -- ...a menos que você digite uma maiúscula
o.inccommand = 'nosplit' -- mostra o resultado do :s/// enquanto digita

-- Janelas
o.splitright = true   -- split vertical abre à direita
o.splitbelow = true   -- split horizontal abre embaixo

-- Arquivos
o.undofile = true     -- undo sobrevive a fechar o arquivo
o.swapfile = false    -- sem arquivos .swp
o.autowrite = true    -- salva sozinho ao trocar de buffer com alguns comandos
o.updatetime = 200    -- reage mais rápido (git/LSP/destaques)
o.timeoutlen = 300    -- tempo para completar um atalho (ex.: Espaço + ff)
