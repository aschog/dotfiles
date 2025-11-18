return {
  {
    "OXY2DEV/markview.nvim",
    ft = { "markdown" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons", -- optional but makes it look better
    },
    config = function()
      require("markview").setup({
        preview = {
          auto_start = false, -- start manually
          auto_close = true,
        },
      })

      -- Keybinding: toggle markdown preview
      vim.keymap.set(
        "n",
        "<leader>mp",
        function()
          require("markview").toggle()
        end,
        { desc = "Toggle Markdown preview (in buffer)" }
      )
    end,
  },
}
