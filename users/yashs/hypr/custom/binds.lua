local term = "footclient"
local file = "thunar"
local web = "librewolf"

local mod = "SUPER"
local mod_a = mod .. " + ALT"
local mod_c = mod .. " + CTRL"
local mod_s = mod .. " + SHIFT"

hl.bind(mod .. " + C", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))

hl.bind(mod .. " + D", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))

hl.bind(mod .. " + O", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))

hl.bind(mod .. " + W", hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"))

hl.bind(mod .. " + S", hl.dsp.exec_cmd("noctalia msg settings-toggle"))

hl.bind("CTRL" .. " + SHIFT + " .. "S", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"))

hl.bind("PRINT", hl.dsp.exec_cmd("noctalia msg screenshot-region"))

hl.bind(mod_s .. " + Backspace", hl.dsp.exec_cmd("noctalia msg session lock"))

hl.bind(mod_c .. " + B", hl.dsp.exec_cmd("noctalia msg bar-togggle"))

hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(term))

hl.bind(mod .. " + F", hl.dsp.exec_cmd(web))

hl.bind("ALT" .. " + F", hl.dsp.exec_cmd(web .. " --private-window "))

hl.bind(mod .. " + L", hl.dsp.exec_cmd(web .. " -P " .. "Work"))

hl.bind(mod .. " + E", hl.dsp.exec_cmd(file))

local closeWindowBind = hl.bind(mod .. " + Q", hl.dsp.window.close())
local fullscreenWindowBind =
	hl.bind("ALT" .. " + RETURN", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + P", hl.dsp.window.pseudo())

-- Focus/swap master
hl.bind(mod .. " + H", hl.dsp.layout("focusmaster"))
hl.bind(mod .. " + M", hl.dsp.layout("swapwithmaster"))

-- Adjust master size
hl.bind("SUPER + SHIFT + RIGHT", hl.dsp.layout("mfact +0.05"))
hl.bind("SUPER + SHIFT + LEFT", hl.dsp.layout("mfact -0.05"))

-- Cycle through windows
hl.bind(mod .. " + A", hl.dsp.layout("cyclenext"))
hl.bind(mod .. " + S", hl.dsp.layout("cycleprev"))

-- Move focus with mod + arrow keys
hl.bind(mod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Scroll through existing workspaces with mod + scroll
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
-- Move/resize windows with mod + LMB/RMB and dragging
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Example special workspace (scratchpad)
-- hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Switch workspaces with mod + [0-9]
-- Move active window to a workspace with mod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind("F3", hl.dsp.exec_cmd("noctalia msg volume-up"), { locked = true, repeating = true })
hl.bind("F2", hl.dsp.exec_cmd("noctalia msg volume-down"), { locked = true, repeating = true })
hl.bind("F1", hl.dsp.exec_cmd("noctalia msg volume-mute"), { locked = true, repeating = true })
hl.bind("F4", hl.dsp.exec_cmd("noctalia msg mic-mute"), { locked = true, repeating = true })
-- hl.bind("F4", hl.dsp.exec_cmd("noctalia msg mic-up"), { locked = true, repeating = true })
-- hl.bind("F4", hl.dsp.exec_cmd("noctalia msg mic-down"), { locked = true, repeating = true })
hl.bind("F8", hl.dsp.exec_cmd("noctalia msg brightness-up"), { locked = true, repeating = true })
hl.bind("F7", hl.dsp.exec_cmd("noctalia msg brightness-down"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("noctalia msg media next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("noctalia msg media pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("noctalia msg media play"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("noctalia msg media previous"), { locked = true })
