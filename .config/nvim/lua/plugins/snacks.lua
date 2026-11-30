return {
  "folke/snacks.nvim",
  opts = {
    zen = {
      center = false, -- Preserve vertical scroll position instead of centering the cursor.
      toggles = {
        dim = false,
        diagnostics = true,
        -- Neovim 0.12 can crash while drawing stale LSP hint positions.
        inlay_hints = false,
      },
      show = {
        statusline = true,
        tabline = true,
      },
      win = {
        width = function()
          return math.floor(vim.o.columns * (vim.g.zen_width_percent or 60) / 100)
        end,
        height = 0, -- Full height; only add horizontal margins.
      },
    },
  },
}
