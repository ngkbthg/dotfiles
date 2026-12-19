return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        visible = true, -- Show filtered items with different highlight
        hide_dotfiles = false, -- Never hide dotfiles!
        hide_gitignored = false, -- Also showgitignored dotfiles if you want
        hide_hidden = false, -- Show hidden files on Windows
      },
    },
  },
}
