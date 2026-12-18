local awful = require("awful")
local wibox = require("wibox")
local gears = require("gears")
local dpi = require("beautiful.xresources").apply_dpi

local module = require(... .. ".module")

return function(s)
	s.mypromptbox = awful.widget.prompt() -- Create a promptbox.

	-- Create the wibox
	s.mywibox = awful.wibar({
		position = "bottom",
		screen = s,
		-- stretch = false,
		height = dpi(45),
		-- width = dpi(500),
		bg = "#191724aa",
		-- margins = { top = dpi(8) },
		widget = {
			layout = wibox.layout.align.horizontal,
			expand = "none",
			-- Left widgets.
			{
				{
					layout = wibox.layout.fixed.horizontal,
					wibox.widget.textbox("      "),
					module.taglist(s),
				},
				widget = wibox.container.place,
				halign = "left",
				valign = "center",
			},
			-- Middle widgets.
			{
				module.active(s),
				widget = wibox.container.place,
				halign = "center",
				valign = "center",
			},
			-- Right widgets.
			{
				{
					layout = wibox.layout.fixed.horizontal,
					{
						{
							wibox.widget.textclock(
								"<span font='Roboto Condensed 15' foreground='#e0def4'>%H:%M</span>"
							),
							widget = wibox.container.margin,
							left = dpi(12),
							right = dpi(12),
						},
						widget = wibox.container.background,
						bg = "#1f1d2e88",
						shape = function(cr, w, h)
							gears.shape.rounded_rect(cr, w, h, dpi(8))
						end,
					},
					wibox.widget.textbox("      "),
				},
				widget = wibox.container.place,
				halign = "right",
				valign = "center",
			},
		},
	})
end
