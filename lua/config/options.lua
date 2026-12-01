-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Mantém cmd.exe como shell interno rápido no Windows (pwsh fica configurado no snacks.terminal)
-- Editor e comportamento alinhados ao workflow atual
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.relativenumber = true
vim.opt.spelllang = { "en", "pt_br" }

vim.g.editorconfig = true
vim.g.autoformat = true

-- Performance e responsividade do cursor
vim.opt.clipboard = "" -- Evita chamadas síncronas ao win32yank.exe em toda edição (use <leader>y / <leader>p)
vim.g.snacks_animate = false
vim.opt.smoothscroll = false
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number" -- Destaca só o número da linha, evitando redesenho da linha inteira
vim.opt.statuscolumn = "" -- Usa gutter nativo em C em vez de Lua por linha visível
vim.g.trouble_lualine = false -- Evita consultas LSP de símbolos no CursorMoved
vim.opt.pumblend = 0
vim.opt.winblend = 0
vim.opt.updatetime = 300
vim.opt.synmaxcol = 240
