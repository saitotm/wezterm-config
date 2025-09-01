local wezterm = require("wezterm")
local params = require("lua.common.params")

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	local SOLID_RIGHT_ARROW = wezterm.nerdfonts.pl_left_hard_divider

	local proc = tab.active_pane.foreground_process_name
	local title = proc:match("([^/\\]+)$") or proc
	local index = tab.tab_index + 1

	local title_length = params.tab_width - 6
	if #title < title_length then
		title = title .. string.rep(" ", title_length - #title)
	elseif #title > title_length then
		title = string.sub(title, 1, title_length)
	end

	title = string.format(" %d: %s ", index, title)

	if tab.is_active then
		return {
			{ Background = { Color = params.palette.chip_on } },
			{ Foreground = { Color = params.palette.fg_on } },
			{ Text = title },
			{ Background = { Color = params.palette.bar_bg } },
			{ Foreground = { Color = params.palette.chip_on } },
			{ Text = SOLID_RIGHT_ARROW },
		}
	else
		return {
			{ Background = { Color = params.palette.chip_off } },
			{ Foreground = { Color = params.palette.fg_off } },
			{ Text = title },
			{ Background = { Color = params.palette.bar_bg } },
			{ Foreground = { Color = params.palette.chip_off } },
			{ Text = SOLID_RIGHT_ARROW },
		}
	end
end)
