-- System clipboard (via OSC 52, see lua/options.lua)
-- <leader>y / <leader>Y  -> copy to system clipboard
-- <leader>p / <leader>P  -> paste from system clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { noremap = true, desc = "Yank to system clipboard" })
vim.keymap.set("n", "<leader>Y", '"+y$', { noremap = true, desc = "Yank to end of line to system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { noremap = true, desc = "Paste after from system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>P", '"+P', { noremap = true, desc = "Paste before from system clipboard" })
