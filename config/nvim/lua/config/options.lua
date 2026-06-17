-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here


-- ~/.config/nvim/lua/config/options.lua
local o = vim.opt

o.expandtab = false   -- używaj prawdziwych tabów
o.tabstop    = 4      -- wizualnie 4 spacje
o.shiftwidth = 4      -- przesunięcie >> i <<
o.softtabstop= 0      -- Tab w insert = '\t'
o.autoindent = true
o.smartindent = true
vim.opt.swapfile = false   -- wyłącz tworzenie plików .swp


vim.opt.ruler = true     -- Pokazuje kolumnę i linię na statuslinie
vim.opt.cursorcolumn = true -- Opcjonalnie: podświetla całą kolumnę, gdzie jest kursor


vim.opt.relativenumber = false
