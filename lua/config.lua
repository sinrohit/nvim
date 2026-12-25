-- Global options
require("options")

-- Enable new UI2 (cmd maxheight and msg timeout are now configured via 'messagesopt', defaulting to 50% / 4000ms)
require("vim._core.ui2").enable({
	msg = {
		targets = "cmd",
		dialog = { height = 0.5 },
		msg = { height = 0.5 },
		pager = { height = 1 },
	},
})

require("ui")
require("editor")
require("keybindings")
require("autocmds")
require("terminal")
require("ai")
