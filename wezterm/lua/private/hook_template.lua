local wezterm = require("wezterm")

local function get_active_window()
	for _, w in ipairs(wezterm.gui.gui_windows()) do
		if w:is_focused() then
			return w
		end
	end
	return nil
end

wezterm.on("jump-obsidian", function(window, pane)
	window:perform_action(wezterm.action.EmitEvent("preserve-focus-tab"), pane)
	window:perform_action(wezterm.action.SwitchToWorkspace({ name = "Obsidian" }), pane)

	wezterm.time.call_after(0.01, function()
		local active = get_active_window()

		if not active then
			for _, w in ipairs(wezterm.gui.gui_windows()) do
				if w:active_workspace() == "Obsidian" then
					active = w
					break
				end
			end
		end
		if not active or active:active_workspace() ~= "Obsidian" then
			return
		end

		active:perform_action(wezterm.action.ActivateTab(0), active:active_pane())

		wezterm.time.call_after(0.01, function()
			if active then
				active:perform_action(wezterm.action.EmitEvent("reset-focus-update"), active:active_pane())
			end
		end)
	end)
end)

wezterm.on("gui-startup", function(cmd)
	local obsidian_path = "/Library/Mobile Documents/iCloud~md~obsidian/Documents/Main/"

	local mux = wezterm.mux
	local home = wezterm.home_dir

	local cfg_tab, cfg_pane, cfg_win = mux.spawn_window({
		workspace = "Obsidian",
		cwd = home .. obsidian_path,
	})

	cfg_tab:set_title("Obsidian")
	cfg_pane:send_text("nvim\n")

	local dev_win, dev_pane, dev_tab = mux.spawn_window({
		workspace = "dev",
		cwd = home,
	})

	mux.set_active_workspace("dev")
end)
