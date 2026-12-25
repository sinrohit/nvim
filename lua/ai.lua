local _99 = require("99")
local fidget_progress = require("fidget.progress")
local Terminal = require("toggleterm.terminal").Terminal

-- Custom provider wrapping Google Antigravity CLI (`agy`)
local AntigravityProvider = setmetatable({}, { __index = _99.Providers.BaseProvider })

local home = vim.uv.os_homedir() or os.getenv("HOME") or ""
local agy_settings = vim.json.encode({
	permissions = {
		deny = {
			"command(rm -rf)",
			"command(sudo)",
			"command(git push)",
			"command(git reset)",
			"command(git clean)",
			"command(dd)",
			"command(mkfs)",
			"read_file(" .. home .. "/.ssh)",
			"write_file(" .. home .. "/.ssh)",
			"read_file(" .. home .. "/.aws)",
			"write_file(" .. home .. "/.aws)",
			"read_file(" .. home .. "/.gnupg)",
			"write_file(" .. home .. "/.gnupg)",
		},
	},
})

local function summarize_event(ev)
	if ev.event == "step_update" and ev.step_update then
		local s = ev.step_update
		if s.state ~= "ACTIVE" then
			return nil
		end
		if s.step_type == "tool" then
			local name = s.tool_name or (s.tool_info and s.tool_info.name) or "tool"
			local params = s.tool_info and s.tool_info.parameters or {}
			local detail = params.CommandLine
				or params.TargetFile
				or params.AbsolutePath
				or params.Path
				or params.DirectoryPath
			if type(detail) == "string" and detail ~= "" then
				if not params.CommandLine then
					detail = vim.fs.basename(detail)
				end
				detail = detail:gsub("%s+", " ")
				if #detail > 45 then
					detail = detail:sub(1, 42) .. "..."
				end
				return name .. ": " .. detail
			end
			return name
		elseif s.step_type == "agent_response" then
			return "responding..."
		end
	end
	return nil
end

function AntigravityProvider._build_command(_, query, context)
	local cmd = {
		"agy",
		"--dangerously-skip-permissions",
		"--sandbox",
		"--settings",
		agy_settings,
		"--disable-slash-commands",
		"--output-format",
		"stream-json",
	}
	if context.model and context.model ~= "" then
		table.insert(cmd, "--model")
		table.insert(cmd, context.model)
	end
	table.insert(cmd, "--print")
	table.insert(cmd, query)
	return cmd
end

function AntigravityProvider:make_request(query, context, observer)
	local stderr_chunks = {}
	local stdout_buf = ""
	local last_msg = nil
	local result_err = nil
	local handle = fidget_progress.handle.create({
		title = "99",
		lsp_client = { name = "agy" },
		message = "starting...",
	})

	local wrapped = vim.tbl_extend("force", {}, observer, {
		on_stdout = function(chunk)
			if not chunk or chunk == "" then
				return
			end
			stdout_buf = stdout_buf .. chunk
			while true do
				local nl = stdout_buf:find("\n", 1, true)
				if not nl then
					break
				end
				local line = stdout_buf:sub(1, nl - 1)
				stdout_buf = stdout_buf:sub(nl + 1)
				local ok, ev = pcall(vim.json.decode, line)
				if ok and type(ev) == "table" then
					if ev.event == "result" and ev.result and ev.result.status ~= "SUCCESS" then
						result_err = ev.result.error or ev.result.status
					end
					local msg = summarize_event(ev)
					if msg and msg ~= last_msg then
						last_msg = msg
						handle:report({ message = msg })
					end
				end
			end
		end,
		on_stderr = function(line)
			if line and line ~= "" then
				table.insert(stderr_chunks, line)
			end
			if observer.on_stderr then
				observer.on_stderr(line)
			end
		end,
		on_complete = function(status, res)
			if status == "cancelled" then
				handle:cancel()
			else
				handle:finish()
			end
			if status == "failed" or (status == "success" and vim.trim(res or "") == "") then
				local err = vim.trim(table.concat(stderr_chunks, "\n"))
				local msg = err ~= "" and err
					or (result_err and result_err ~= "" and result_err)
					or (res ~= "" and res or "empty response (see <leader>9l)")
				vim.notify("99 (agy): " .. msg, vim.log.levels.WARN)
			end
			if observer.on_complete then
				observer.on_complete(status, res)
			end
		end,
	})
	return _99.Providers.BaseProvider.make_request(self, query, context, wrapped)
end

function AntigravityProvider._get_provider_name()
	return "AntigravityProvider"
end

function AntigravityProvider._get_default_model()
	return "" -- uses the default model configured in ~/.gemini/antigravity-cli/settings.json
end

-- Register so `select_provider()` also includes AntigravityProvider
_99.Providers.AntigravityProvider = AntigravityProvider

local basename = vim.fs.basename(vim.uv.cwd() or "")
_99.setup({
	provider = AntigravityProvider,
	logger = {
		level = _99.DEBUG,
		path = "/tmp/" .. basename .. ".99.debug",
		print_on_error = true,
	},
	tmp_dir = "./tmp",
	md_files = {
		"AGENT.md",
	},
})

-- On-demand interactive Antigravity CLI float (hidden until toggled)
local agy_term = Terminal:new({
	cmd = "agy",
	direction = "float",
	float_opts = {
		border = "rounded",
	},
})

vim.keymap.set("n", "<leader>9a", function()
	agy_term:toggle()
end, { noremap = true, silent = true, desc = "99: toggle interactive agy" })

vim.keymap.set("v", "<leader>9v", function()
	_99.visual()
end, { desc = "99: visual prompt" })

vim.keymap.set("n", "<leader>9s", function()
	_99.search()
end, { desc = "99: search" })

vim.keymap.set("n", "<leader>9x", function()
	_99.stop_all_requests()
end, { desc = "99: stop requests" })

vim.keymap.set("n", "<leader>9o", function()
	_99.open()
end, { desc = "99: open last result" })

vim.keymap.set("n", "<leader>9l", function()
	_99.view_logs()
end, { desc = "99: view logs" })

vim.keymap.set("n", "<leader>9m", function()
	require("99.extensions.fzf_lua").select_model()
end, { desc = "99: select model" })

vim.keymap.set("n", "<leader>9p", function()
	require("99.extensions.fzf_lua").select_provider()
end, { desc = "99: select provider" })
