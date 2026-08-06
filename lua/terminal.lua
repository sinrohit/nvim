vim.pack.add({
	{ src = "https://github.com/akinsho/toggleterm.nvim" },
})

require("toggleterm").setup({
	hide_numbers = true,
	shade_filetypes = {},
	shade_terminals = true,
	shading_factor = 1, -- number, not string — the snippet you found has "1" as a string, likely a typo
	start_in_insert = true,
	insert_mappings = true,
	terminal_mappings = true,
	persist_size = true,
})

local Terminal = require("toggleterm.terminal").Terminal
local lazygit = Terminal:new({
	cmd = "lazygit",
	direction = "float",
	float_opts = {
		border = "rounded",
	},
})

vim.keymap.set("n", "<leader>gg", function()
	lazygit:toggle()
end, { noremap = true, silent = true })

vim.keymap.set("n", "<c-t>", "<cmd>ToggleTerm<cr>", { noremap = true, silent = true })

-- Leave terminal-insert mode -> normal mode (same as <C-\><C-n>).
-- Double-Esc so single <Esc> still reaches TUI apps like lazygit/fzf/claude.
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { noremap = true, silent = true, desc = "Terminal: exit to normal mode" })
