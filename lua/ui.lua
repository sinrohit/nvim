-- Themes
vim.pack.add({
	"https://github.com/ellisonleao/gruvbox.nvim",
})
require("gruvbox").setup()
vim.cmd([[colorscheme gruvbox]])

-- Icons
vim.pack.add({ "https://github.com/nvim-tree/nvim-web-devicons" })

-- Buffer/Window management
vim.pack.add({ "https://github.com/akinsho/bufferline.nvim" })
require("bufferline").setup()

-- Git status
vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })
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

-- Treesitter
vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })
require("nvim-treesitter").install({ "go", "lua", "c", "cpp", "nix", "rust", "markdown", "markdown_inline" })
