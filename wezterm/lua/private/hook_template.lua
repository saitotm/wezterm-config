local wezterm = require("wezterm")

wezterm.on("gui-startup", function(cmd)
	local obsidian_path = "/Library/Mobile Documents/iCloud~md~obsidian/Documents/Main/"

	local mux = wezterm.mux
	local home = wezterm.home_dir

	local cfg_win, cfg_pane, cfg_tab = mux.spawn_window({
		workspace = "config",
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
