-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
require("config.options")
require("config.autocmds")
require("config.keymaps")
require("lazy").setup("plugins")


-- Załaduj wszystkie moduły z katalogu lua/plugins
for _, name in ipairs(vim.fn.readdir(vim.fn.stdpath("config") .. "/lua/plugins")) do
  require("plugins." .. name:gsub("%.lua$", ""))
end


