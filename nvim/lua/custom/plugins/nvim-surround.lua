-- Wraps word

return {
	{
		"kylechui/nvim-surround",
		version = "*",
		event = "VeryLazy",
		opts = {},

		keys = {
			-- Wrap the word under the cursor
			{ "<leader>''", "ysiw'", desc = "Wrap word in single quotes", remap = true },
			{ "<leader>'\"", 'ysiw"', desc = "Wrap word in double quotes", remap = true },
			{ "<leader>'(", "ysiw)", desc = "Wrap word in parentheses", remap = true },
			{ "<leader>'[", "ysiw]", desc = "Wrap word in brackets", remap = true },
			{ "<leader>'{", "ysiw}", desc = "Wrap word in braces", remap = true },
			{ "<leader>'`", "ysiw`", desc = "Wrap word in backticks", remap = true },

			-- Change surrounding characters
			{ "<leader>'c", "cs", desc = "Change surrounding characters", remap = true },

			-- Delete surrounding characters
			{ "<leader>'d", "ds", desc = "Delete surrounding characters", remap = true },
		},
	},
}
