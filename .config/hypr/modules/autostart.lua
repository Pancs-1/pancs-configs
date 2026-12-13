-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function () 
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)
hl.on("hyprland.start", function () 
	--Looks
	hl.exec_cmd("hyprpaper")

	--Utils
	hl.exec_cmd("foot --server")
	hl.exec_cmd("udiskie")
	hl.exec_cmd("nm-applet")
	hl.exec_cmd("waybar")
end)
