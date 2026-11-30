return {
  "neovim/nvim-lspconfig",
  opts = {
    -- Work around Neovim's "Invalid 'col': out of range" inlay-hint bug.
    -- Remove this override once the upstream renderer bounds-checks stale hints.
    inlay_hints = {
      enabled = false,
    },
  },
}
