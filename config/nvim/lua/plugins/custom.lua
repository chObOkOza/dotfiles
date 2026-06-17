-- ~/.config/nvim/lua/plugins/custom.lua
return {
  {
    "dense-analysis/ale",
    ft = { "c", "h" }, -- ładowanie przy otwarciu plików .c i .h
    config = function()
      vim.g.ale_linters = { c = { "gcc", "norminette" } }
      vim.g.ale_fixers = { c = { "remove_trailing_lines", "trim_whitespace" } }
      vim.g.ale_fix_on_save = 1
    end,
  },
}
