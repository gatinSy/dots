local awful = require("awful")
local wibox = require("wibox")
local gears = require("gears")

local mod = require("binds.mod")
local modkey = mod.modkey

local function update(self, t)
	local bg = self:get_children_by_id("bg")[1]
	bg.bg = t.selected and "#e0def4dd" or "#1f1d2e88"
	bg.forced_width = t.selected and 38 or 28

	local label = self:get_children_by_id("label")[1]
	local fg = t.selected and "#21202e" or "#e0def4"
	label.markup = "<span foreground='" .. fg .. "'>" .. t.name .. "</span>"
end

return function(s)
	-- Create a taglist widget
	return awful.widget.taglist({
		screen = s,
		filter = awful.widget.taglist.filter.all,
		layout = { layout = wibox.layout.fixed.horizontal, spacing = 6 },
		widget_template = {
			{
				{ id = "label", align = "center", widget = wibox.widget.textbox },
				id = "bg",
				forced_height = 28,
				shape = function(cr, w, h)
					gears.shape.rounded_rect(cr, w, h, 8)
				end,
				widget = wibox.container.background,
			},
			valign = "center",
			widget = wibox.container.place,
			create_callback = update,
			update_callback = update,
		},
		buttons = {
			-- Left-clicking a tag changes to it.
			awful.button(nil, 1, function(t)
				t:view_only()
			end),
			-- Mod + Left-clicking a tag sends the currently focused client to it.
			awful.button({ modkey }, 1, function(t)
				if client.focus then
					client.focus:move_to_tag(t)
				end
			end),
			-- Right-clicking a tag makes its contents visible in the current one.
			awful.button(nil, 3, awful.tag.viewtoggle),
			-- Mod + Right-clicking a tag makes the currently focused client visible
			-- in it.
			awful.button({ modkey }, 3, function(t)
				if client.focus then
					client.focus:toggle_tag(t)
				end
			end),
			-- Mousewheel scrolling cycles through tags.
			awful.button(nil, 4, function(t)
				awful.tag.viewprev(t.screen)
			end),
			awful.button(nil, 5, function(t)
				awful.tag.viewnext(t.screen)
			end),
		},
	})
end
