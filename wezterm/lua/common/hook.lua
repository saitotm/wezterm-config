local wezterm = require("wezterm")
local params = require("lua.common.params")

local transparent = false
local focus_tab = {
	curr = nil, -- { ws = "dev", tab = 1 }
	prev = nil,
}
local skip_focus_update = false

local function in_copy(window)
	local key_table = window:active_key_table()

	return (key_table == "copy_mode") or (key_table == "search_mode")
end

local function update_focus_tab(window)
	local ws = window:active_workspace()
	local tab = window:active_tab()
	local tid = tab and tab:tab_id() or nil

	if not focus_tab.curr then
		focus_tab.curr = { ws = ws, tab = tid }
		return
	end

	if skip_focus_update then
		return
	end

	if focus_tab.curr.ws ~= ws or focus_tab.curr.tab ~= tid then
		focus_tab.prev = focus_tab.curr
		focus_tab.curr = { ws = ws, tab = tid }
	end
end

local function update_right_status(window)
	local ws = window:active_workspace()
	local p = {
		chip_bg = "#3a444a",
		chip_fg = "#c7d0c0",
		accent = "#a7c080",
		copy = "#d9d341",
	}

	window:set_right_status(wezterm.format({
		{ Background = { Color = p.chip_bg } },
		{ Foreground = { Color = in_copy(window) and p.copy or p.accent } },
		{ Text = " ● " },
		{ Foreground = { Color = p.chip_fg } },
		{ Text = ws .. " " },
	}))
end

wezterm.on("update-status", function(window, pane)
	update_focus_tab(window)
	update_right_status(window)
end)

wezterm.on("smart-jump", function(window, pane)
	if focus_tab.prev then
		if focus_tab.prev.ws == focus_tab.curr.ws then
			window:perform_action(wezterm.action.ActivateLastTab, pane)
		else
			window:perform_action(wezterm.action.SwitchToWorkspace({ name = focus_tab.prev.ws }), pane)
		end
		return
	end

	window:perform_action(wezterm.action.ActivateLastTab, pane)
end)

wezterm.on("toggle-transparency", function(window, pane)
	transparent = not transparent
	if transparent then
		window:set_config_overrides({
			window_background_opacity = params.opacity_on.window_bg,
			text_background_opacity = params.opacity_on.text_bg,
		})
	else
		window:set_config_overrides({
			window_background_opacity = params.opacity_off.window_bg,
			text_background_opacity = params.opacity_off.text_bg,
		})
	end
end)

wezterm.on("preserve-focus-tab", function(window, pane)
	skip_focus_update = true
end)

wezterm.on("reset-focus-update", function(window, pane)
	skip_focus_update = false
end)

wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	local SOLID_RIGHT_ARROW = wezterm.nerdfonts.pl_left_hard_divider

	local title = tab.tab_title
	if not (title and #title > 0) then
		local proc = tab.active_pane.foreground_process_name
		title = proc:match("([^/\\]+)$") or proc
	end

	local index = tab.tab_index + 1

	local title_length = params.tab_width - 7
	if #title < title_length then
		title = title .. string.rep(" ", title_length - #title)
	elseif #title > title_length then
		title = string.sub(title, 1, title_length)
	end

	title = string.format(" %d: %s ", index, title)

	if tab.is_active then
		return {
			{ Background = { Color = params.palette.chip_on } },
			{ Foreground = { Color = params.palette.bar_bg } },
			{ Text = SOLID_RIGHT_ARROW },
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
			{ Foreground = { Color = params.palette.bar_bg } },
			{ Text = SOLID_RIGHT_ARROW },
			{ Background = { Color = params.palette.chip_off } },
			{ Foreground = { Color = params.palette.fg_off } },
			{ Text = title },
			{ Background = { Color = params.palette.bar_bg } },
			{ Foreground = { Color = params.palette.chip_off } },
			{ Text = SOLID_RIGHT_ARROW },
		}
	end
end)
