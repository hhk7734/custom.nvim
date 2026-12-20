return {
  -- https://github.com/folke/which-key.nvim
  "folke/which-key.nvim",

  event = "VeryLazy",

  opts = {
    spec = {
      { "<leader>b", group = "Buffers" },
      { "<leader>f", group = "Find" },
      { "<leader>h", group = "Git Hunk" },
      { "<leader>s", group = "Search & Replace" },
    },
  },
}
