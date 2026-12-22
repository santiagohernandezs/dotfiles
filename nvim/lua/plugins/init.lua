vim.pack.add({
  -- Treesitter, LSP, lintin and formatting
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/mfussenegger/nvim-lint",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/b0o/SchemaStore.nvim",
  "https://github.com/stevearc/conform.nvim",

  -- Extras
  "https://github.com/lewis6991/gitsigns.nvim",
  -- "https://github.com/vyfor/cord.nvim",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/daedlock/matugen.nvim",
  "https://github.com/nvim-mini/mini.icons",
  'https://github.com/saghen/blink.lib',
  'https://github.com/saghen/blink.cmp',
  "https://github.com/stevearc/oil.nvim",
  'https://github.com/vague-theme/vague.nvim'

})

-- [[ Plugin Configurations ]]
require("plugins.extra")
require("plugins.lsp")
require("plugins.lint")
require("plugins.treesitter")
require("plugins.conform")
