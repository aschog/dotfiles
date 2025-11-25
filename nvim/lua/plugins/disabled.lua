return {
  { "akinsho/bufferline.nvim", enabled = false },
  -- Disable the copilot.lua plugin
  {
    "zbirenbaum/copilot.lua",
    enabled = false,
  },
  -- Disable the associated nvim-cmp source if it's still being loaded
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      opts.sources = vim.tbl_filter(function(source)
        return source.name ~= "copilot"
      end, opts.sources)
    end,
  },
}
