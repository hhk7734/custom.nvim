local function delete_buffer(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].buftype ~= "" then
    return
  end

  if vim.bo[bufnr].modified then
    vim.notify("Buffer has unsaved changes. Save with :w or force close with :bd!", vim.log.levels.WARN)
    return
  end

  local wins = vim.fn.win_findbuf(bufnr)
  if #wins > 0 then
    local alt = vim.fn.bufnr("#")
    local replacement = nil
    if alt > 0 and alt ~= bufnr and vim.api.nvim_buf_is_valid(alt) and vim.bo[alt].buflisted and vim.bo[alt].buftype == "" then
      replacement = alt
    else
      for _, b in ipairs(vim.api.nvim_list_bufs()) do
        if b ~= bufnr and vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and vim.bo[b].buftype == "" then
          replacement = b
          break
        end
      end
    end

    if not replacement then
      replacement = vim.api.nvim_create_buf(true, false)
    end

    for _, win in ipairs(wins) do
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_set_buf(win, replacement)
      end
    end
  end

  vim.api.nvim_buf_delete(bufnr, { force = false })
end

return {
  -- https://github.com/akinsho/bufferline.nvim
  "akinsho/bufferline.nvim",

  event = "VeryLazy",

  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },

  keys = {
    { "]b", "<cmd>BufferLineCycleNext<CR>", desc = "Next buffer" },
    { "[b", "<cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer" },
    { "]B", "<cmd>BufferLineMoveNext<CR>", desc = "Move buffer right" },
    { "[B", "<cmd>BufferLineMovePrev<CR>", desc = "Move buffer left" },
    { "<leader>bb", "<cmd>BufferLinePick<CR>", desc = "Pick buffer" },
    { "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Toggle pin buffer" },
    {
      "<leader>bd",
      function()
        delete_buffer()
      end,
      desc = "Close buffer",
    },
    { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other buffers" },
  },

  opts = {
    options = {
      mode = "buffers",
      close_command = delete_buffer,
      right_mouse_command = delete_buffer,
      diagnostics = "nvim_lsp",
      show_buffer_close_icons = true,
      show_close_icon = false,
      offsets = {
        {
          filetype = "neo-tree",
          text = "File Explorer",
          text_align = "center",
          separator = true,
        },
        {
          filetype = "grug-far",
          text = "Search & Replace",
          text_align = "center",
          separator = true,
        },
      },
    },
  },
}
