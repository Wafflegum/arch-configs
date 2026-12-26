-- Create Color Code: Color Picker and Highlighter

return {
	"uga-rosa/ccc.nvim",
	keys = {
		{
			"<leader>ccc",
			"<cmd>CccPick<CR>",
			desc = "Color Picker",
		},
		{
			"<leader>ch",
			"<cmd>CccHighlighterToggle<CR>",
			desc = "Toggle Color Highlighter",
		},
	},
	opts = {
		highlighter = {
			auto_enable = true,
			lsp = true,
		},
	},
}
