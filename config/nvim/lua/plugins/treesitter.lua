return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- Obejście braku nowej GLIBC w klastrze 42 (używaj gcc/clang zamiast binarnego CLI)
      local install = require("nvim-treesitter.install")
      install.prefer_git = true
      install.compilers = { "gcc", "clang" }

      -- Lista parserów do zainstalowania
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "c",
        "cpp",
        "lua",
        "python",
        "bash",
        "markdown",
        "markdown_inline",
        "vim",
        "vimdoc",
      })
    end,
  },
}
