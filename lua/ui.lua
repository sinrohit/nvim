-- Theme
require("tokyonight").setup()
vim.cmd([[colorscheme tokyonight-storm]])

-- Session management (disable auto-restore on startup so snacks.dashboard stays open)
local nivvie = require("nivvie")
nivvie.setup({ autorestore = false })

-- Dashboard (main screen), sidebar file explorer, indent guides, notifier, word highlights
local snacks = require("snacks")
snacks.setup({
	dashboard = {
		enabled = true,
		sections = {
			{ section = "header" },
			{ section = "keys", gap = 1, padding = 1 },
		},
		preset = {
			keys = {
				{ icon = " ", key = "f", desc = "Find File", action = ":FzfLua files" },
				{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
				{ icon = " ", key = "g", desc = "Find Text", action = ":FzfLua live_grep" },
				{ icon = " ", key = "r", desc = "Recent Files", action = ":FzfLua oldfiles" },
				{ icon = " ", key = "c", desc = "Config", action = ":FzfLua files cwd=~/.config/nvim" },
				{
					icon = " ",
					key = "s",
					desc = "Restore Session",
					action = function()
						if vim.uv.fs_stat(nivvie.get_path()) then
							nivvie.autorestored = true
							nivvie.restore()
						else
							vim.notify("No saved session for " .. vim.fn.getcwd(), vim.log.levels.INFO)
						end
					end,
				},
				{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
			},
		},
	},
	explorer = { enabled = true, replace_netrw = true },
	picker = { enabled = true },
	indent = { enabled = true },
	notifier = { enabled = true },
	words = { enabled = true },
})

-- Save session on exit whenever real files were opened or saved (not when quitting from the dashboard)
vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
	callback = function(ev)
		if vim.bo[ev.buf].buftype == "" and vim.api.nvim_buf_get_name(ev.buf) ~= "" and vim.fn.argc() == 0 then
			nivvie.autorestored = true
			return true
		end
	end,
})

vim.keymap.set("n", "<leader>e", function()
	snacks.explorer()
end, { desc = "File explorer (sidebar)" })
vim.keymap.set("n", "<leader>un", function()
	snacks.notifier.hide()
end, { desc = "Dismiss notifications" })
vim.keymap.set("n", "]]", function()
	snacks.words.jump(vim.v.count1)
end, { desc = "Next reference" })
vim.keymap.set("n", "[[", function()
	snacks.words.jump(-vim.v.count1)
end, { desc = "Prev reference" })

-- Floating cmdline, messages, and LSP popups (replaces vim._core.ui2)
require("noice").setup({
	lsp = {
		-- fidget.nvim handles LSP + 99 progress; blink.cmp handles signature help
		progress = { enabled = false },
		signature = { enabled = false },
		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = true,
			["vim.lsp.util.stylize_markdown"] = true,
		},
	},
	presets = {
		bottom_search = true,
		command_palette = true,
		long_message_to_split = true,
		lsp_doc_border = true,
	},
})

-- Buffer/Window management
require("bufferline").setup()

-- Statusline
require("lualine").setup({
	options = {
		theme = "tokyonight",
		globalstatus = true,
		component_separators = { left = "", right = "" },
		section_separators = { left = "", right = "" },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch", "diff", "diagnostics" },
		lualine_c = { { "filename", path = 1 } },
		lualine_x = {
			{
				function()
					local clients = vim.lsp.get_clients({ bufnr = 0 })
					if #clients == 0 then
						return ""
					end
					local names = vim.tbl_map(function(c)
						return c.name
					end, clients)
					return " " .. table.concat(names, ", ")
				end,
			},
			"filetype",
		},
		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
})

-- Git status
require("gitsigns").setup({
	current_line_blame = true, -- Toggle with `:Gitsigns toggle_current_line_blame`
	current_line_blame_opts = {
		virt_text = true,
		virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
		delay = 1000,
		ignore_whitespace = false,
		virt_text_priority = 100,
		use_focus = true,
	},
	current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
})

-- Highlight & search TODO / FIXME / NOTE comments
require("todo-comments").setup()
vim.keymap.set("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next todo comment" })
vim.keymap.set("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Prev todo comment" })
vim.keymap.set("n", "<leader>ft", "<cmd>TodoFzfLua<cr>", { desc = "Find todos" })
