vim.api.nvim_create_autocmd("VimResized", {
	pattern = "*",
	command = "wincmd =",
	desc = "Automatically resize windows when the host window size changes.",
})

vim.api.nvim_create_autocmd("TextYankPost", {
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({ higroup = "CurSearch", timeout = 200 })
	end,
	desc = "Highlight yanked text",
})

vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
	callback = function(data)
		local msg = data.event == "RecordingEnter" and "Recording macro..." or "Macro recorded"
		vim.notify(msg, vim.log.levels.INFO, { title = "Macro" })
	end,
	desc = "Notify when recording macro",
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = "*.tmpl",
	callback = function()
		vim.bo.filetype = "gohtmltmpl"
	end,
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "BufWinEnter", "WinEnter", "TermOpen" }, {
	pattern = "term://*",
	callback = function()
		vim.api.nvim_command("startinsert")
	end,
})

-- Reload buffers whose file changed on disk.
-- `autoread` (see options.lua) does the reload; these events force the check.
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
	pattern = "*",
	callback = function()
		if vim.fn.mode() ~= "c" and vim.fn.getcmdwintype() == "" then
			vim.cmd("checktime")
		end
	end,
	desc = "Check for external file changes and reload",
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
	pattern = "*",
	callback = function()
		vim.notify("File changed on disk, reloaded", vim.log.levels.WARN, { title = "autoread" })
	end,
	desc = "Notify when a file was reloaded from disk",
})
