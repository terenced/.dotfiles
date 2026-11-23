-- Key bindings, loaded from init.lua with require("keys").
-- Migrated from ~/.tmux.conf (prefix ctrl+space) and Ghostty config.

local PREFIX = "ctrl+space"

local function pre(key, action, args)
	rex.bind(PREFIX .. ">" .. key, action, args)
end

-- Prefix passthrough: the prefix twice sends the prefix to the program.
pre(PREFIX, "pane.send_key", { key = PREFIX })

pre("r", "client.config.reload")
pre("\\", "pane.split", { direction = "right" })
pre("shift+5", "pane.split", { direction = "right" })
pre("-", "pane.split", { direction = "down" })
pre("'", "pane.split", { direction = "down" })
pre("x", "pane.close")
-- tmux default: prefix $ is rename-session.
pre("shift+4", "session.rename")

rex.bind("cmd+u", "client.setting.interface.appearance.style")
pre("t", "toggle_theme")

-- Custom actions (actions.lua) --------------------------------------------
pre("p", "open_project")
pre("j", "jane_dev")
