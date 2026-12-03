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

hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
	hl.exec_cmd("zapfast")
	hl.exec_cmd("hyprpm reload")
	hl.exec_cmd("systemctl --user enable --now hyprpolkitagent")
	hl.exec_cmd("vesktop", { workspace = "special:discord silent" })
	hl.exec_cmd("gnome-keyring-daemon --start")
	hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
	hl.exec_cmd("sleep 2 && otd daemon")
end)
