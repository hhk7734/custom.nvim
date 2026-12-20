return {
  -- https://github.com/folke/which-key.nvim
  "folke/which-key.nvim",

  event = "VeryLazy",

  opts = {
    spec = {
      { "<leader>f", group = "Find" },
      { "<leader>s", group = "Search & Replace" },
    },
  },
}
