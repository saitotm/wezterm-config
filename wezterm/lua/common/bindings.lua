local wezterm = require("wezterm")

return {
	bypass_mouse_reporting_modifiers = "CMD",
	mouse_bindings = {
		{
			event = { Up = { streak = 1, button = "Left" } },
			mods = "CMD",
			action = wezterm.action.OpenLinkAtMouseCursor,
		},
	},
	keys = {
		{
			key = "u",
			mods = "ALT",
			action = wezterm.action.EmitEvent("toggle-transparency"),
		},
	},
}
