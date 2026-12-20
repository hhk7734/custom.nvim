return {
  -- https://github.com/MagicDuck/grug-far.nvim
  "MagicDuck/grug-far.nvim",

  cmd = { "GrugFar", "GrugFarWithin" },

  keys = {
    {
      "<leader>sr",
      function()
        require("grug-far").open({ transient = true })
      end,
      mode = "n",
      desc = "Search and replace",
    },
    {
      "<leader>sr",
      function()
        require("grug-far").with_visual_selection({ transient = true })
      end,
      mode = "v",
      desc = "Search and replace selection",
    },
    {
      "<leader>sw",
      function()
        require("grug-far").open({
          transient = true,
          prefills = { search = vim.fn.expand("<cword>") },
        })
      end,
      mode = "n",
      desc = "Search and replace word under cursor",
    },
  },

  opts = {
    windowCreationCommand = "topleft vsplit | vertical resize 30 | setlocal winfixwidth",
    openTargetWindow = {
      preferredLocation = "right",
      exclude = { "neo-tree" },
    },
    keymaps = {
      close = { n = "q" },
    },
  },
}
