return {
  {
    "folke/snacks.nvim",
    -- ... other settings like priority and lazy
    opts = {
      -- your other configuration options
      picker = {
        sources = {
          explorer = {
            layout = {
              layout = {
                position = "right",
              },
            },
          },
        },
      },
    },
  },
}
