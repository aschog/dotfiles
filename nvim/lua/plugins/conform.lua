return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" }, -- Run before a file is written
	config = function()
		require("conform").setup({
			-- Set up formatters for different filetypes
			formatters_by_ft = {
				-- Other filetypes...
				dart = { "dart_format" },
			},
			-- Enable formatting on save for all filetypes
			format_on_save = {
				timeout_ms = 500,
				lsp_fallback = true, -- Use LSP formatters as a fallback
			},
		})
	end,
}
