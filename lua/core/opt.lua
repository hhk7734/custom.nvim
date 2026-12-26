-- options
-- local o = vim.o
-- list and map style options helper
local opt = vim.opt

opt.list = true
opt.listchars:append({
  tab = "»-",
  lead = "·",
  trail = "·",
  extends = "»",
  precedes = "«",
})

-- Enable 24-bit RGB color (required by bufferline and modern colorschemes).
opt.termguicolors = true

opt.clipboard = "unnamedplus"
if vim.env.SSH_TTY and not vim.env.DISPLAY and not vim.env.WAYLAND_DISPLAY then
  local osc52 = require("vim.ui.clipboard.osc52")
  local function paste()
    return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = paste, ["*"] = paste },
  }
end
opt.cursorline = true

opt.ignorecase = true
opt.smartcase = true

opt.tabstop = 4
opt.shiftwidth = 4

opt.keymodel = { "startsel" }

-- Numbers
opt.number = true
opt.numberwidth = 2
opt.ruler = false
opt.showcmd = false

-- Keep text stable when panels open/close at the bottom.
opt.splitkeep = "screen"

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
