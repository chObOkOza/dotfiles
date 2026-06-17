-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")


-- ~/.config/nvim/lua/config/autocmds.lua
local api = vim.api

api.nvim_create_autocmd("BufNewFile", {
  pattern = {"*.c", "*.h"},
  callback = function()
    vim.cmd("0r ~/.config/nvim/templates/skeleton42.c")
    local fname = vim.fn.expand("%:t")
    local user  = os.getenv("USER")
    local date  = os.date("%Y/%m/%d %H:%M:%S")
    vim.cmd(string.format("silent! %%s/{FILE}/%s/g", fname))
    vim.cmd(string.format("silent! %%s/{USER}/%s/g", user))
    vim.cmd(string.format("silent! %%s/{DATE}/%s/g", date))
  end,
})
