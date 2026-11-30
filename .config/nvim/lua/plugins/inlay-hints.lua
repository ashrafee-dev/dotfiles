return {
  "neovim/nvim-lspconfig",
  init = function()
    -- Neovim 0.12's inlay-hint renderer can briefly reuse a hint position
    -- after its line was shortened. Keep hints enabled, but let only that
    -- namespace clamp stale extmark positions instead of raising an error.
    if vim.g.inlay_hint_extmark_workaround then
      return
    end

    require("vim.lsp.inlay_hint")
    local inlay_hint_ns = vim.api.nvim_get_namespaces()["nvim.lsp.inlayhint"]
    if not inlay_hint_ns then
      return
    end

    local set_extmark = vim.api.nvim_buf_set_extmark
    vim.api.nvim_buf_set_extmark = function(bufnr, ns_id, line, col, opts)
      if ns_id == inlay_hint_ns then
        opts = vim.tbl_extend("force", {}, opts, { strict = false })
      end
      return set_extmark(bufnr, ns_id, line, col, opts)
    end
    vim.g.inlay_hint_extmark_workaround = true
  end,
}
