return {
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        preset = "default",
        ["<CR>"] = { "fallback" },
        ["<Tab>"] = {
          "select_and_accept",
          "snippet_forward",
          function(cmp)
            local has_tabout, tabout = pcall(require, "tabout")
            if has_tabout and tabout.can_tabout and tabout.can_tabout() then
              tabout.tabout()
              return true
            end
          end,
          "fallback",
        },
        ["<S-Tab>"] = {
          "snippet_backward",
          function(cmp)
            local has_tabout, tabout = pcall(require, "tabout")
            if has_tabout and tabout.can_tabout_backward and tabout.can_tabout_backward() then
              tabout.tabout_backward()
              return true
            end
          end,
          "fallback",
        },
      },
      completion = {
        documentation = {
          auto_show = false,
        },
      },
    },
  },
}