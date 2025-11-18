-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<D-a>", "ggVG", { desc = "Select All" })

-- Run corresponding Dart test file using neotest
vim.keymap.set("n", "<leader>tn", function()
  local neotest = require("neotest")
  local file = vim.fn.expand("%:p") -- full path of current file

  -- Only trigger inside lib/
  if not file:match("/lib/") then
    print("Not inside lib/ folder")
    return
  end

  -- Compute the corresponding test file path
  local test_file = file:gsub("/lib/", "/test/"):gsub("%.dart$", "_test.dart")

  -- Check if it exists
  if vim.fn.filereadable(test_file) == 1 then
    -- vim.cmd("vsplit " .. test_file)
    neotest.run.run(test_file)
  else
    print("❌ Test file not found: " .. test_file)
  end
end, { desc = "Run corresponding Dart test file with Neotest" })
