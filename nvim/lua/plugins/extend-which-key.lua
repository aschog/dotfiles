return {
  "folke/which-key.nvim",
  opts = function(_, opts)
    opts.win = opts.win or {}
    opts.layout = opts.layout or {}

    -- Full width (entire Neovim screen)
    local width = vim.o.columns
    opts.win.width = width

    -- Centering is now trivial because it's full width
    opts.win.col = 0

    -- Bottom alignment
    opts.win.row = vim.o.lines - 4

    opts.win.border = "rounded"

    -- Center the text inside the full-width panel
    opts.layout.align = "center"

    return opts
  end,
}
