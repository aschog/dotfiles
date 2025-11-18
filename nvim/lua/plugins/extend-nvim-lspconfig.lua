-- lua/plugins/dartls.lua

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        virtual_text = false,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      },

      -- LazyVim inlay hints integration
      inlay_hints = {
        enabled = false,
      },
    },
  },
}
