return {
  "smjonas/inc-rename.nvim",
  -- Ensure the plugin is loaded before we try to use its functions.
  -- The 'keys' table ensures this plugin is loaded the moment we hit this keymap.
  keys = {
    -- The standard Neovim/LSP rename command is <leader>rn.
    -- We want to override this with the new 'inc-rename' functionality.
    {
      "<leader>rn",
      function()
        -- The inc_rename function is now guaranteed to exist here.
        require("inc_rename").setup()
        return true
      end,
      desc = "Incremental Rename (LSP)",
      -- By setting mode="n", this is a Normal mode mapping.
      mode = "n",
    },
  },
  config = function()
    require("inc_rename").setup()
  end,
}
