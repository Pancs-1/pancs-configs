---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier --


function by_layout(map)
    return function()
        local w = hl.get_active_special_workspace() or hl.get_active_workspace()
        local action = w and map[w.tiled_layout]
        if action then hl.dispatch(action) end
    end
end



hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

-- make it float and resize
hl.bind("SUPER + V", function()
    local w = hl.get_active_window()
    if w == nil then return end

    local was_tiled = not w.floating
    hl.dispatch(hl.dsp.window.float({ action = "toggle", window = w }))

    if was_tiled then
        hl.dispatch(hl.dsp.window.resize({ x = 800, y = 600, relative = false, window = w }))
        hl.dispatch(hl.dsp.window.center({ window = w }))
    end
end)

hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))-- dwindle only
hl.bind(mainMod .. " + H", hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))


-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("music"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:music" }))

hl.bind(mainMod .. " + G",         hl.dsp.workspace.toggle_special("games"))
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.window.move({ workspace = "special:games" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- ScreenShot ---
-- Full screen
hl.bind("PRINt", hl.dsp.exec_cmd("grim - | swappy -f -"))

-- Select part
hl.bind("SHIFT + PRINt", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | swappy -f -]]))

-- Move Windows
hl.bind(mainMod .. " + SHIFT + Left",  hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + Up",    hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + Down",  hl.dsp.window.move({ direction = "d" }))


-- LAYOUT CONTROLE --
-- change layout of workspace
hl.bind(mainMod .. " + Tab", function()
    local w = hl.get_active_workspace()
    local target = (w.tiled_layout == "scrolling") and "dwindle" or "scrolling"
    hl.workspace_rule({ workspace = w.addressable_name, layout = target })
end)


hl.bind(mainMod .. " + Left",  by_layout({ scrolling = hl.dsp.layout("focus l"), dwindle = hl.dsp.focus({ direction = "l" }) }))
hl.bind(mainMod .. " + Right", by_layout({ scrolling = hl.dsp.layout("focus r"), dwindle = hl.dsp.focus({ direction = "r" }) }))
hl.bind(mainMod .. " + Up",    by_layout({ scrolling = hl.dsp.layout("focus u"), dwindle = hl.dsp.focus({ direction = "u" }) }))
hl.bind(mainMod .. " + Down",  by_layout({ scrolling = hl.dsp.layout("focus d"), dwindle = hl.dsp.focus({ direction = "d" }) }))
-- Scrolling
hl.bind(mainMod .. " + ALT + Left",  hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + ALT + Right", hl.dsp.layout("swapcol r"))

