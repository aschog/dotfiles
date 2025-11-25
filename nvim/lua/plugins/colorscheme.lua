return {
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_highlights = function(hl, c)
        hl.WinSeparator = {
          fg = c.blue,
          bold = true,
        }
      end,
    },
  },
}
