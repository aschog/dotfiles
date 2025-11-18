return {
  "abecodes/tabout.nvim",
  event = "InsertCharPre",
  dependencies = { "nvim-treesitter", "nvim-cmp" },
  config = function()
    require("tabout").setup({
      tabkey = "<Tab>",             -- key to trigger tabout
      backwards_tabkey = "<S-Tab>", -- shift-tab to go backward
      act_as_tab = true,            -- behaves like tab if no pair found
      enable_backwards = true,
      completion = true,            -- integrates with nvim-cmp
      ignore_beginning = true,
    })
  end,
}
