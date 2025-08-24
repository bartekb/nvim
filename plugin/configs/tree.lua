require("neo-tree").setup {
  source_selector = {
    winbar = true,
    statusline = false,
  },
  filesystem = {
    filtered_items = {
      visible = true,
      hide_dotfiles = false,
      hide_gitignored = false,
    },
  },
}
