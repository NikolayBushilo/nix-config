local mod = "SUPER"

-- OPEN PROGRAMS
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(kitty))
hl.bind(mod .. " + B", hl.dsp.exec_cmd(firefox))
hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd(rofi -show drun -show-icons))

-- CLOSE WINDOW
hl.bind(mod .. " + W", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + W", hl.dsp.window.kill())

-- WINDOW STATE
hl.bind(mod .. " + M", hl.dsp.window.fullscreen_state({internal = 2, client = 0 }))
hl.bind(mod .. " + SHIFT + M", hl.dsp.window.fullscreen_state({ internal = 2, client = 2 }))
hl.bind(mod .. " + F", hl.dsp.window.float({ action = "toggle" }))

-- CHANGE WINDOW FOCUS
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "left" ))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "down" ))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "up" ))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "right" ))

-- MOVE FOCUSED WINDOW
hl.bind(mod .. " + SHIFT + H", hl.dsp.window({ direction = "left" ))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window({ direction = "down" ))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window({ direction = "up" ))
hl.bind(mod .. " + SHIFT + L", hl.dsp.window({ direction = "right" ))

-- MOUSE AND TRACKPAD(to do)
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- WORKSPACE
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- LAPTOP MULTIMEDIA KEYS
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl set 5%-"),                  { locked = true, repeating = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
