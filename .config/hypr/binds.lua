local terminal = "kitty"
local fileManager = "luciole"
local browser = "/home/zee/.local/bin/zen"

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local ipc = "noctalia msg"

-- Noctalia keybinds
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(ipc .. " panel-toggle control-center"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(ipc .. " panel-toggle tray-drawer"))
-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("kitty btop"))
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + escape", hl.dsp.exec_cmd(ipc .. " panel-toggle session"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F ", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + D", hl.dsp.workspace.toggle_special("discord"))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.window.move({ workspace = "special:discord" }))
hl.bind(mainMod .. " + W", hl.dsp.workspace.toggle_special("whatsapp"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.window.move({ workspace = "special:whatsapp" }))
hl.bind(mainMod .. " + M", hl.dsp.workspace.toggle_special("music"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special:music" }))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("noctalia msg panel-toggle ahmedhossamdev/sticky-notes:panel"))
hl.bind(
	mainMod .. " + SHIFT + N",
	hl.dsp.exec_cmd("noctalia msg plugin ahmedhossamdev/sticky-notes:service all new-note")
)

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Screenshot bindings
hl.bind("Print", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"))
hl.bind("SUPER + SHIFT + Print", hl.dsp.exec_cmd("noctalia msg screenshot-region"))

-- Zoom configs

local MAX_ZOOM = 3.0
local MIN_ZOOM = 1.0
local STEP = 0.25

local function adjust_zoom(offset)
	local current = hl.get_config("cursor.zoom_factor")
	local next_zoom = offset and (current + offset) or MIN_ZOOM
	next_zoom = math.max(MIN_ZOOM, math.min(MAX_ZOOM, next_zoom))
	hl.config({ cursor = { zoom_factor = next_zoom } })
end

-- Keybinds (with repeating enabled when held down)
hl.bind("SUPER + equal", function()
	adjust_zoom(STEP)
end, { repeating = true })
hl.bind("SUPER + minus", function()
	adjust_zoom(-STEP)
end, { repeating = true })
hl.bind("SUPER + SHIFT + equal", function()
	adjust_zoom(nil)
end)
hl.bind("SUPER + SHIFT + minus", function()
	adjust_zoom(nil)
end)

-- wl-kbptr binds
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("sh -c 'pidof -q wl-kbptr || wl-kbptr -o modes=floating,click'"))
hl.bind(
	mainMod .. " + ALT + SPACE",
	hl.dsp.exec_cmd("sh -c 'pidof -q wl-kbptr || wl-kbptr -o modes=floating,click -o mode_click.button=right'")
)
hl.bind(
	mainMod .. " + CTRL + SHIFT + SPACE",
	hl.dsp.exec_cmd("sh -c 'pidof -q wl-kbptr || wl-kbptr -o modes=floating,click -o mode_click.button=middle'")
)
-- Double-click via wl-kbptr (chains two left clicks after selecting the floating label)
hl.bind(
	mainMod .. " + SHIFT + SPACE",
	hl.dsp.exec_cmd(
		"flock -n /tmp/wl-kbptr.lock sh -c 'wl-kbptr -o modes=floating && sleep 0.05 && wlrctl pointer move 1 0 && wlrctl pointer click left && sleep 0.05 && wlrctl pointer click left'"
	)
)
-- Hover-only tile grid mode (moves cursor without clicking)
hl.bind(mainMod .. " + CTRL + SPACE", hl.dsp.exec_cmd("sh -c 'pidof -q wl-kbptr || wl-kbptr -o modes=tile'"))

-- Keyboard scrolling binds (ALT passes vertical wheel events cleanly in Electron & egui)
local repeat_opts = { locked = true, repeating = true }
hl.bind(mainMod .. " + ALT + H", hl.dsp.exec_cmd("ydotool mousemove -w -- -3 0"), repeat_opts)
hl.bind(mainMod .. " + ALT + J", hl.dsp.exec_cmd("ydotool mousemove -w -- 0 -3"), repeat_opts)
hl.bind(mainMod .. " + ALT + K", hl.dsp.exec_cmd("ydotool mousemove -w -- 0 3"), repeat_opts)
hl.bind(mainMod .. " + ALT + L", hl.dsp.exec_cmd("ydotool mousemove -w -- 3 0"), repeat_opts)

-- wl-kbptr killer
hl.bind(mainMod .. " + SHIFT + CTRL + K", hl.dsp.exec_cmd("pkill wl-kbptr"))
