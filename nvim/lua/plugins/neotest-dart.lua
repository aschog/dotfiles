return {
  "sidlatau/neotest-dart",
  dependencies = {
    "nvim-neotest/neotest",
  },
  config = function()
    require("neotest").setup({
      adapters = {
        require("neotest-dart")({
          command = "flutter", -- Use 'flutter' for Flutter projects
          use_lsp = true,
        }),
      },
    })
  end,
}
