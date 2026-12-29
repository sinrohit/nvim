-- Leader mappings
vim.g.mapleader = " "

-- Misc options
vim.opt.splitright = true
vim.opt.splitbelow = true

-- line numbers
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.relativenumber = true

-- redefine word boundaries - '_' is a word separator, this helps with snake_case
vim.opt.iskeyword:remove("_")

-- search settings
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- indentations settings
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 0
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Enable break indent & column guide
vim.opt.breakindent = true
vim.opt.linebreak = true
vim.opt.colorcolumn = "100"

-- Statusline handles mode display
vim.opt.showmode = false

-- nice font icons or something
vim.g.have_nerd_font = true

vim.opt.grepprg = "rg --vimgrep"

-- reload files changed outside of neovim (paired with the checktime autocmd)
vim.opt.autoread = true

-- disabe swap, backup and undo files
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.local/state/nvim/undodir"

vim.g.markdown_recommended_style = 0

-- System clipboard over SSH via OSC 52.
-- Copies travel as a terminal escape sequence that Windows Terminal writes to
-- the Windows clipboard directly - no X server / xclip / X-forwarding needed.
local osc52 = require("vim.ui.clipboard.osc52")
vim.g.clipboard = {
	name = "OSC 52",
	copy = {
		["+"] = osc52.copy("+"),
		["*"] = osc52.copy("*"),
	},
	paste = {
		["+"] = osc52.paste("+"),
		["*"] = osc52.paste("*"),
	},
}
