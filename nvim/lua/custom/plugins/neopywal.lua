-- "neopywal" colorscheme follows wallust (~/.cache/wallust/colors_neopywal.vim)

-- code colors are the code_* lines written by ~/.config/wallust/terminal.py
local function code_colors()
	local f = io.open(vim.fn.expand("~/.cache/wallust/colors_neopywal.vim"))
	if not f then return end
	local c = {}
	for name, hex in f:read("*a"):gmatch('let code_(%w+) = "(#%x+)"') do c[name] = hex end
	f:close()
	if not c.comment then return end
	local function set(groups, hl)
		for _, g in ipairs(groups) do vim.api.nvim_set_hl(0, g, hl) end
	end
	set({ "Keyword", "Statement", "Conditional", "Repeat", "Include", "Exception", "@keyword",
		"@keyword.import", "@keyword.return", "@keyword.function", "@keyword.operator",
		"@keyword.conditional", "@keyword.repeat", "@tag", "@tag.builtin" }, { fg = c.keyword })
	set({ "Comment", "@comment" }, { fg = c.comment })
	set({ "String", "Character", "@string" }, { fg = c.string })
	set({ "Number", "Boolean", "Float", "Constant", "@number", "@boolean", "@constant" }, { fg = c.value })
	set({ "Function", "@function", "@function.call", "@function.builtin", "@function.method",
		"@function.method.call", "@constructor" }, { fg = c["function"] })
	set({ "Type", "@type", "@type.builtin", "@tag.attribute" }, { fg = c.type })
	set({ "CursorLine", "ColorColumn" }, { bg = "#373737" }) -- kitty.conf makes this one translucent
end

-- no bold or italics anywhere, including the theme's own UI groups
local function plain()
	for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
		if hl.bold or hl.italic then
			hl.bold, hl.italic = false, false
			if hl.cterm then hl.cterm.bold, hl.cterm.italic = false, false end
			vim.api.nvim_set_hl(0, name, hl)
		end
	end
end

-- reload an open nvim when wallust rewrites the palette (wallpaper change)
local function watch()
	local dir = vim.fn.expand("~/.cache/wallust")
	local timer = assert(vim.uv.new_timer())
	_G.wallust_watch = assert(vim.uv.new_fs_event())
	_G.wallust_watch:start(dir, {}, function(_, file)
		if file ~= "colors_neopywal.vim" then return end
		timer:start(500, 0, vim.schedule_wrap(function()
			if not (vim.g.colors_name or ""):match("^neopywal") then return end
			vim.cmd("NeopywalCompile")
			vim.cmd.colorscheme("neopywal-dark")
		end))
	end)
end

return {
	"RedsXDD/neopywal.nvim",
	name = "neopywal",
	lazy = false,
	priority = 1000,
	opts = { use_palette = "wallust", transparent_background = true, notify = "error" },
	init = function()
		vim.o.background = "dark" -- never flip to the light style
		vim.api.nvim_create_autocmd("ColorScheme", { pattern = "neopywal*", callback = function()
			code_colors()
			plain()
		end })
		watch()
	end,
}
