-- File explorer
vim.pack.add({ "https://github.com/stevearc/oil.nvim" })
require("oil").setup()
vim.keymap.set("n", "<leader>e", ":Oil<cr>", { noremap = true, silent = true })

-- LSP
vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

-- LSP progress/status popup
vim.pack.add({ "https://github.com/j-hui/fidget.nvim" })
require("fidget").setup({
	notification = {
		window = { normal_hl = "MsgArea", winblend = 100 },
	},
	progress = {
		display = { done_icon = "󰗡" },
	},
})

-- Formatter
vim.pack.add({ "https://github.com/stevearc/conform.nvim" })
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		-- Conform will run multiple formatters sequentially
		nix = { "nixfmt" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		toml = { "taplo" },
		zig = { "zigfmt" },
		go = { "goimports", "gofmt" },
		-- You can also customize some of the format options for the filetype
		rust = { "rustfmt", lsp_format = "fallback" },
		-- You can use a function here to determine the formatters dynamically
		python = function(bufnr)
			if require("conform").get_formatter_info("ruff_format", bufnr).available then
				return { "ruff_format" }
			else
				return { "isort", "black" }
			end
		end,
		-- Use the "*" filetype to run formatters on all filetypes.
		["*"] = { "codespell" },
		-- Use the "_" filetype to run formatters on filetypes that don't
		-- have other formatters configured.
		["_"] = { "trim_whitespace" },
	},

	format_on_save = {
		-- I recommend these options. See :help conform.format for details.
		lsp_format = "fallback",
		timeout_ms = 500,
	},
})

-- Picker
vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })
vim.keymap.set("n", "<leader><leader>", ":FzfLua<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>ff", ":FzfLua files<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fb", ":FzfLua buffers<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fh", ":FzfLua help_tags<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fg", ":FzfLua live_grep<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>gr", ":FzfLua lsp_references<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>gd", ":FzfLua lsp_definitions<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fd", ":FzfLua diagnostics_document<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>fD", ":FzfLua diagnostics_workspace<cr>", { noremap = true, silent = true })

-- Picker for my configs
vim.keymap.set("n", "<leader>cn", ":FzfLua files cwd=~/.config/nvim<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>ca", ":FzfLua files cwd=~/.config/<cr>", { noremap = true, silent = true })

-- Help
vim.pack.add({ "https://github.com/folke/which-key.nvim" })

-- Diagnostics
local function on_jump(diagnostic, bufnr)
	if not diagnostic then
		return
	end
	vim.diagnostic.show(
		diagnostic.namespace,
		bufnr,
		{ diagnostic },
		{ virtual_lines = { current_line = true }, virtual_text = false }
	)
end
vim.diagnostic.config({ jump = { on_jump = on_jump } })

-- Plugin management
vim.keymap.set("n", "<leader>up", function()
	vim.pack.update()
end, { noremap = true, silent = true })
-- Autocompletion
-- NOTE: in-built autocompletion
-- vim.autocomplete = true
-- vim.completeopt = "fuzzy,menu,popup,noinsert"
-- vim.api.nvim_create_autocmd("LspAttach", {
-- 	group = vim.api.nvim_create_augroup("my.lsp", {}),
-- 	callback = function(ev)
-- 		local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
-- 		if client:supports_method("textDocument/implementation") then
-- 			-- Create a keymap for vim.lsp.buf.implementation ...
-- 		end
--
-- 		-- Enable auto-completion. Note: Use CTRL-Y to select an item. |complete_CTRL-Y|
-- 		if client:supports_method("textDocument/completion") then
-- 			-- Optional: trigger autocompletion on EVERY keypress. May be slow!
-- 			-- local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
-- 			-- client.server_capabilities.completionProvider.triggerCharacters = chars
--
-- 			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
-- 		end
--
-- 		-- Auto-format ("lint") on save.
-- 		-- Usually not needed if server supports "textDocument/willSaveWaitUntil".
-- 		if
-- 			not client:supports_method("textDocument/willSaveWaitUntil")
-- 			and client:supports_method("textDocument/formatting")
-- 		then
-- 			vim.api.nvim_create_autocmd("BufWritePre", {
-- 				group = vim.api.nvim_create_augroup("my.lsp", { clear = false }),
-- 				buffer = ev.buf,
-- 				callback = function()
-- 					vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, timeout_ms = 1000 })
-- 				end,
-- 			})
-- 		end
-- 	end,
-- })

vim.pack.add({
	{
		src = "https://github.com/saghen/blink.cmp",
		opts_extend = { "sources.default" },
		version = "v1",
	},
})
require("blink.cmp").setup({
	-- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
	-- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
	-- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
	--
	-- See the fuzzy documentation for more information
	fuzzy = { implementation = "lua" },

	-- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
	-- 'super-tab' for mappings similar to vscode (tab to accept)
	-- 'enter' for enter to accept
	-- 'none' for no mappings
	--
	-- All presets have the following mappings:
	-- C-space: Open menu or open docs if already open
	-- C-n/C-p or Up/Down: Select next/previous item
	-- C-e: Hide menu
	-- C-k: Toggle signature help (if signature.enabled = true)
	--
	-- See :h blink-cmp-config-keymap for defining your own keymap
	keymap = {
		preset = "super-tab",
		["<C-n>"] = { "show", "select_next", "fallback" },
		["<C-p>"] = { "show", "select_prev", "fallback" },
	},

	appearance = {
		-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
		-- Adjusts spacing to ensure icons are aligned
		nerd_font_variant = "mono",
	},

	-- (Default) Only show the documentation popup when manually triggered
	completion = {
		menu = {
			draw = {
				columns = {
					{ "label", "label_description", gap = 1 },
					{ "kind" },
				},
			},
		},
		documentation = { auto_show = true },
		trigger = {
			prefetch_on_insert = true,
			show_on_blocked_trigger_characters = { " ", "\n", "\t" },
			show_on_insert_on_trigger_character = true,
			show_on_keyword = true,
			show_on_trigger_character = true,
		},
	},

	signature = { enabled = true, window = {
		show_documentation = false,
	} },

	cmdline = { enabled = false },

	-- Default list of enabled providers defined so that you can extend it
	-- elsewhere in your config, without redefining it, due to `opts_extend`
	sources = {
		providers = {
			buffer = { enabled = true },
			cmdline = { enabled = false },
			lsp = { enabled = true },
			omni = { enabled = true },
			path = { enabled = true },
			snippets = { enabled = true },
		},
	},
})

-- Markdown in-editor rendering
-- Needs the `markdown` and `markdown_inline` treesitter parsers (see lua/ui.lua).
vim.pack.add({ "https://github.com/OXY2DEV/markview.nvim" })
local markview_presets = require("markview.presets")
require("markview").setup({
	-- Render in these modes; "hybrid" mode leaves the line under the cursor as
	-- raw text so it stays editable while everything else stays rendered.
	preview = {
		modes = { "n", "i", "no", "c" },
		hybrid_modes = { "i" },
		callbacks = {
			on_enable = function(_, win)
				vim.wo[win].conceallevel = 2
				vim.wo[win].concealcursor = "nc"
			end,
		},
	},

	markdown = {
		headings = markview_presets.headings.glow,
		checkboxes = markview_presets.checkboxes.nerd,
		horizontal_rules = markview_presets.horizontal_rules.thin,
		code_blocks = {
			pad_amount = 1,
		},
		list_items = {
			marker_minus = { add_padding = false },
			marker_plus = { add_padding = false },
			marker_star = { add_padding = false },
			marker_dot = { add_padding = false },
		},
	},
})
vim.keymap.set(
	"n",
	"<leader>mv",
	":Markview toggle<cr>",
	{ noremap = true, silent = true, desc = "Toggle markdown rendering" }
)

-- Session Management
vim.pack.add({
	{
		src = "https://github.com/comfysage/nivvie.nvim",
		version = "5ca4fe448f1281ddcf4fb131b159772dcb1a18d3",
	},
})
