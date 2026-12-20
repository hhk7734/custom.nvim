return {
  -- https://github.com/nvim-lualine/lualine.nvim
  "nvim-lualine/lualine.nvim",

  event = "VeryLazy",

  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },

  opts = {
    options = {
      theme = "auto",
      globalstatus = true,
    },
  },

  config = function(_, opts)
    vim.opt.showmode = false
    require("lualine").setup(opts)
  end,
}
