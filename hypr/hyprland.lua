-- Hyprland Lua config (converted from hyprland.conf) https://wiki.hypr.land/configuring/

------------------
---- MONITORS ----
------------------

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })

---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "ghostty"
local fileManager = "cosmic-files"
local menu = "vicinae toggle"
local browser = "zen-beta"

-------------------
---- AUTOSTART ----
-------------------

-- Runs once, at compositor start (was exec-once)
hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("dbus-update-activation-environment --systemd --all")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("pidof -x low_battery.sh || bash ~/.config/hypr/battery_script/low_battery.sh")
	hl.exec_cmd("bash ~/.config/hypr/start.sh")
end)

-- Top level, so it runs on every config load (was exec)
hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "18")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "rose-pine-hyprcursor")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 6,
		border_size = 2,

		col = {
			active_border = "rgba(C8C093ff)",
			inactive_border = "rgba(DCD7BAaa)",
		},

		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 8,
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = false,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},

	dwindle = {
		preserve_split = true,
	},

	master = {
		new_status = "master",
	},

	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = true,
	},
	scrolling = {
		column_width = 0.8,
		direction = "right",
	},
})

--------------------
---- ANIMATIONS ----
--------------------

hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,
		sensitivity = 0.75, -- -1.0 - 1.0, 0 means no modification

		touchpad = {
			natural_scroll = true,
		},
	},
})

-- Placeholder from the stock config; delete if you don't own this mouse
hl.device({
	name = "synps/2-synaptics-touchpad",
	sensitivity = 1.0,
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- "Windows" key
local mod = "ALT"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- dwindle
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle

hl.bind("CTRL + SHIFT + l", hl.dsp.layout("move +col"))
hl.bind("CTRL + SHIFT + h", hl.dsp.layout("move -col"))
hl.bind(mod .. "+ SHIFT + l", hl.dsp.layout("swapcol r"))
hl.bind(mod .. "+ SHIFT + h", hl.dsp.layout("swapcol l"))

-- Move focus with mainMod + arrow keys
for _, direction in ipairs({ "left", "right", "up", "down" }) do
	hl.bind(mainMod .. " + " .. direction, hl.dsp.focus({ direction = direction }))
end

-- ALT + Tab: focus the window to the right, then raise it
hl.bind(mod .. " + Tab", function()
	hl.dispatch(hl.dsp.focus({ direction = "right" }))
	hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

-- mainMod + [0-9] switches workspace, adding SHIFT moves the window there
for i = 1, 10 do
	local key = i % 10 -- workspace 10 is on key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows by dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("bash $HOME/.config/hypr/hyprsounds/scripts/volume_up.sh"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("bash $HOME/.config/hypr/hyprsounds/scripts/volume_down.sh"),
	{ locked = true, repeating = true }
)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("bash $HOME/.config/hypr/hyprsounds/scripts/mute_vol.sh"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"), { locked = true })

-- Brightness
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness lower"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness raise"))

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd("bash $HOME/.config/hypr/screenshot-scripts/captureAll.sh"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("bash $HOME/.config/hypr/screenshot-scripts/captureArea.sh"))
hl.bind("CTRL + SHIFT + Print", hl.dsp.exec_cmd("bash $HOME/.config/hypr/screenshot-scripts/captureScreen.sh"))

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "no-blur-unnamed",
	match = { class = "^$", title = "^$" },
	no_blur = true,
})

hl.workspace_rule({
	workspace = "3",
	layout = "scrolling",
	layout_opts = {
		direction = "right",
	},
})
