local wezterm = require("wezterm")

return {
	leader = { key = "b", mods = "ALT", timeout_milliseconds = 1000 },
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
		{
			key = "Tab",
			mods = "ALT",
			action = wezterm.action.EmitEvent("smart-jump"),
		},
		{ key = "n", mods = "ALT", action = wezterm.action.SwitchWorkspaceRelative(1) },
		{ key = "p", mods = "ALT", action = wezterm.action.SwitchWorkspaceRelative(-1) },
		{
			key = "k",
			mods = "ALT",
			action = wezterm.action.ActivateTabRelative(-1),
		},
		{
			key = "j",
			mods = "ALT",
			action = wezterm.action.ActivateTabRelative(1),
		},
		{
			key = "[",
			mods = "LEADER",
			action = wezterm.action.ActivateCopyMode,
		},
		{
			key = "c",
			mods = "LEADER",
			action = wezterm.action.SpawnCommandInNewTab({ cwd = wezterm.home_dir, domain = "DefaultDomain" }),
		},
		{
			key = "r",
			mods = "LEADER",
			action = wezterm.action.PromptInputLine({
				description = "Enter new tab title",
				action = wezterm.action_callback(function(window, pane, line)
					if line then
						window:active_tab():set_title(line)
					end
				end),
			}),
		},
		{
			key = "w",
			mods = "LEADER",
			action = wezterm.action.PromptInputLine({
				description = "Enter new workspace name",
				action = wezterm.action_callback(function(window, pane, line)
					if line and #line > 0 then
						window:perform_action(
							wezterm.action.SwitchToWorkspace({
								name = line,
							}),
							pane
						)
					end
				end),
			}),
		},
		{
			key = "s",
			mods = "LEADER",
			action = wezterm.action_callback(function(win, pane)
				local workspaces = {}
				for i, name in ipairs(wezterm.mux.get_workspace_names()) do
					table.insert(workspaces, {
						id = name,
						label = string.format("%d. %s", i, name),
					})
				end

				local current = wezterm.mux.get_active_workspace()

				win:perform_action(
					wezterm.action.InputSelector({
						action = wezterm.action_callback(function(_, _, id, label)
							if not id and not label then
								wezterm.log_info("Workspace selection canceled")
							else
								win:perform_action(wezterm.action.SwitchToWorkspace({ name = id }), pane)
							end
						end),
						title = "Select workspace",
						choices = workspaces,
						fuzzy = true,
						fuzzy_description = string.format("Select workspace: %s -> ", current),
					}),
					pane
				)
			end),
		},
	},
}
