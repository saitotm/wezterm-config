local wezterm = require("wezterm")

return {
	keys = {
		{
			key = "o",
			mods = "ALT",
			action = wezterm.action.Multiple({
				wezterm.action.SwitchToWorkspace({ name = "config" }),
				wezterm.action.ActivateTab(0),
			}),
		},
	},
}
