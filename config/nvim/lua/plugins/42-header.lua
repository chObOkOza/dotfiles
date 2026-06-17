-- ~/.config/nvim/lua/plugins/42header.lua
return {
  "Diogo-ss/42-header.nvim",
  opts = {
    default_map = false,
    auto_update = true,
    user = "dmirkows",
    mail = "dmirkows@student.42warsaw.pl",
  },
  config = function(_, opts)
    require("42header").setup(opts)
    vim.keymap.set("n", "<Leader>h", "<cmd>Stdheader<cr>", { desc = "Insert 42 header" })
  end,
}

