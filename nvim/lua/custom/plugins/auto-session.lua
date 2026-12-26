-- Restore and save Neovim sessions automatically

return {
	"rmagatti/auto-session",
	lazy = false,

	keys = {
		{
			"<leader>wr",
			"<cmd>AutoSession restore<CR>",
			desc = "Restore Session",
		},
		{
			"<leader>ws",
			"<cmd>AutoSession save<CR>",
			desc = "Save Session",
		},
		{
			"<leader>wl",
			"<cmd>AutoSession search<CR>",
			desc = "List Sessions",
		},
	},

	opts = {
		auto_save = true,
		auto_restore = true,

		-- Restore the last session if the current
		-- directory doesn't have a saved session.
		auto_restore_last_session = true,

		-- Avoid saving sessions for general directories.
		suppressed_dirs = {
			"~/",
			"~/Downloads",
			"/",
		},

		show_auto_restore_notif = true,
	},
}
