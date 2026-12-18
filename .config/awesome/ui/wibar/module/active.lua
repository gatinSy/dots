local wibox = require("wibox")
local gears = require("gears")

return function(s)
	local tb = wibox.widget({
		widget = wibox.widget.textbox,
		align = "center",
		ellipsize = "end",
	})

	local function update()
		local c = client.focus
		local text = (c and c.screen == s) and (c.name or c.class) or ""

		tb.markup = "<span font='Roboto Condensed 15' foreground='#e0def4'>"
			.. gears.string.xml_escape(text)
			.. "</span>"
	end

	client.connect_signal("focus", update)
	client.connect_signal("unfocus", update)
	client.connect_signal("property::name", update)

	update()

	return wibox.widget({
		tb,
		widget = wibox.container.constraint,
		width = 500,
		strategy = "max",
	})
end
