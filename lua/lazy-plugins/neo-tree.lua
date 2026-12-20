return {
  -- https://github.com/nvim-neo-tree/neo-tree.nvim
  "nvim-neo-tree/neo-tree.nvim",

  branch = "v3.x",

  -- neo-tree lazily loads itself internally and needs lazy = false
  -- so opening a directory (e.g. `nvim .`) works cleanly.
  lazy = false,

  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },

  keys = {
    { "<C-b>", "<cmd>Neotree toggle<CR>", desc = "Toggle file explorer" },
    { "<leader>e", "<cmd>Neotree toggle<CR>", desc = "Toggle file explorer" },
  },

  opts = {
    close_if_last_window = true,
    window = {
      width = 30,
    },
    filesystem = {
      follow_current_file = {
        enabled = true,
      },
      hijack_netrw_behavior = "open_default",
      filtered_items = {
        hide_dotfiles = false,
        hide_gitignored = false,
        hide_by_name = {
          ".git",
        },
      },
    },
  },
}
