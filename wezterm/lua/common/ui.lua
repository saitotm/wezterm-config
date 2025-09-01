local params = require("lua.common.params")

return {
	initial_cols = 120,
	initial_rows = 28,

	font_size = 14,

	use_fancy_tab_bar = false,
	window_frame = {
		font_size = 16.0,
	},
	tab_max_width = params.tab_width,
	colors = {
		tab_bar = {
			background = params.palette.bar_bg,
			new_tab = {
				bg_color = params.palette.new_btn_off,
				fg_color = params.palette.fg_off,
				intensity = "Bold",
			},
			new_tab_hover = {
				bg_color = params.palette.new_btn_on,
				fg_color = params.palette.fg_on,
				intensity = "Bold",
				italic = true,
			},
		},
	},

	window_padding = {
		left = 5,
		right = 5,
		top = 5,
		bottom = 1,
	},

	color_scheme = "Everforest Dark (Gogh)",
}
