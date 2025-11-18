return {
  {
    "nvim-flutter/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
    },
    config = function()
      require("flutter-tools").setup({
        debugger = {
          enabled = true,
          run_via_dap = true,
        },
        lsp = {
          color = {
            enabled = true,
          },
          on_attach = function(client)
            -- Disable signature help popup
            client.server_capabilities.signatureHelpProvider = false
          end,
          capabilities = {
            textDocument = {
              completion = {
                completionItem = {
                  snippetSupport = false, -- no placeholders
                },
              },
            },
          },
          settings = {
            dart = {
              showTodos = false,
              completeFunctionCalls = true,
              enableSnippets = true,
              updateImportsOnRename = true,
              closingLabels = false,
            },
          },
          init_options = {
            renameFilesWithClasses = "always",
          },
        },
      })
    end,
  },
}
