-- Waffle keybinds
vim.keymap.set("n", "<leader>tn", ":tabnew<CR>", { desc = "New code tab" })
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "lsp: code action" })
vim.keymap.set("v", "<leader>ca", vim.lsp.buf.code_action, { desc = "lsp: code action [visual]" })
vim.keymap.set(
	"n",
	"<leader>bc",
	":w<CR>:!mkdir -p %:h/output && g++ % -o %:h/output/%:t:r && %:h/output/%:t:r<CR>",
	{ desc = "Build and run c++" }
)
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename)
vim.g.user_emmet_leader_key = "<C-E>"

vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "[S]plit screen [V]ertical" })
