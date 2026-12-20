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

  config = function(_, opts)
    require("grug-far").setup(opts)

    local function apply_highlights()
      vim.api.nvim_set_hl(0, "GrugFarCurrentMatch", { link = "IncSearch" })
      vim.api.nvim_set_hl(0, "GrugFarResultsMatch", { fg = "#e6edf3", bg = "#5a4217", bold = true })
      vim.api.nvim_set_hl(0, "GrugFarResultsMatchAdded", { fg = "#7ee787", bg = "#1b4721", bold = true })
      vim.api.nvim_set_hl(0, "GrugFarResultsMatchRemoved", { fg = "#ffa198", bg = "#5c1f24", bold = true })
    end

    apply_highlights()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("grug-far-highlights", { clear = true }),
      callback = apply_highlights,
    })
  end,
}
