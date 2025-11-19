return {
  "hrsh7th/nvim-cmp",
  opts = function(_, opts)
    opts.window.documentation = require("cmp").config.disable
  end,
}
