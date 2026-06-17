-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- ~/.config/nvim/lua/config/keymaps.lua
local map = vim.keymap.set

-- <Leader>n uruchamia norminette dla aktualnego pliku
map("n", "<Leader>n", ":!norminette %<CR>", { desc = "Run Norminette" })

