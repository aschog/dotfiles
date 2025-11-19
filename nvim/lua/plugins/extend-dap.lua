return {
  -- Enable LazyVim’s DAP extra (required for keymaps and UI)
  { import = "lazyvim.plugins.extras.dap.core" },

  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      local dap = require("dap")

      -------------------------------------------------------------------------
      -- 1. ADAPTERS
      -------------------------------------------------------------------------

      -- Dart / Flutter adapter (works for web, mobile, desktop)
      dap.adapters.dart = {
        type = "executable",
        command = "dart",
        args = { "debug_adapter" },
      }

      -------------------------------------------------------------------------
      -- 2. FLUTTER CONFIGURATIONS
      -------------------------------------------------------------------------

      dap.configurations.flutter = {
        -- Flutter Mobile/Desktop
        {
          name = "Flutter App",
          type = "dart",
          request = "launch",
          program = "${workspaceFolder}/lib/main.dart",
          cwd = "${workspaceFolder}",
        },

        -- Flutter Web (Chrome)
        {
          name = "Flutter Web (Chrome)",
          type = "dart",
          request = "launch",
          program = "${workspaceFolder}/lib/main.dart",
          cwd = "${workspaceFolder}",
          args = {
            "--device-id=chrome",
          },
        },
      }

      -------------------------------------------------------------------------
      -- 3. DART CLI CONFIGURATION
      -------------------------------------------------------------------------

      dap.configurations.dart = {
        {
          name = "Dart CLI",
          type = "dart",
          request = "launch",
          program = "${file}",
          cwd = "${workspaceFolder}",
        },
      }

      -------------------------------------------------------------------------
      -- 4. DAP UI AUTO-OPEN / AUTO-CLOSE
      -------------------------------------------------------------------------
      local dapui = require("dapui")
      dapui.setup()

      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
  },

  ---------------------------------------------------------------------------
  -- 5. FLUTTER TOOLS INTEGRATION (OPTIONAL)
  ---------------------------------------------------------------------------
  {
    "akinsho/flutter-tools.nvim",
    optional = true,
    opts = {
      debugger = {
        enabled = true,
        run_via_daemon = true,
      },
    },
  },
}
