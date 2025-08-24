vim.pack.add({
  { src = "https://github.com/ibhagwan/fzf-lua" },
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = "https://github.com/tpope/vim-fugitive" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range "^1" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  { src = "https://github.com/nvim-neo-tree/neo-tree.nvim", version = vim.version.range "3" },
  -- { src = "https://github.com/vague2k/vague.nvim" },
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { src = "https://github.com/stevearc/conform.nvim" },
  { src = "https://github.com/rachartier/tiny-inline-diagnostic.nvim" }
}, { load = true })

require "plugin.configs.theme"
require "plugin.configs.treesitter"
require "plugin.configs.conform"
require "plugin.configs.tree"
require "plugin.configs.diag"
require "plugin.configs.git"
require "plugin.configs.blink"
require "plugin.configs.fzf"
