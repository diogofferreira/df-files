-- -----------------------------------------------------
-- Mod key
-- -----------------------------------------------------

local mainMod = "ALT"


-- -----------------------------------------------------
-- Application shortcuts
-- -----------------------------------------------------

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("thunar"))

-- Old swaylock bind:
-- hl.bind(mainMod .. " + L",
--     hl.dsp.exec_cmd("swaylock --clock --effect-blur 7x5 --screenshots")
-- )

hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

hl.bind(
    mainMod .. " + F2",
    hl.dsp.exec_cmd("gtk-launch google-chrome-wayland")
)

hl.bind(
    "PRINT",
    hl.dsp.exec_cmd([[bash -c 'source ~/.bashrc && flameshot-focused']])
)

-- Old screenshot bind:
-- hl.bind(
--     "SHIFT + PRINT",
--     hl.dsp.exec_cmd(
--         [[grim -g "$(slurp)" - | tee ~/Pictures/Screenshots/$(date +'%Y-%m-%d-%H%M%S.png') | wl-copy]]
--     )
-- )


-- -----------------------------------------------------
-- Window management
-- -----------------------------------------------------

-- killactive
hl.bind(
    mainMod .. " + Q",
    hl.dsp.window.close()
)

-- fullscreen, 1
hl.bind(
    mainMod .. " + F",
    hl.dsp.window.fullscreen({
        mode = 1,
    })
)

-- togglefloating
hl.bind(
    mainMod .. " + SHIFT + SPACE",
    hl.dsp.window.float({
        action = "toggle",
    })
)


-- -----------------------------------------------------
-- App launcher
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + SPACE",
    hl.dsp.exec_cmd("wofi")
)


-- -----------------------------------------------------
-- Move focus
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + left",
    hl.dsp.focus({ direction = "l" })
)

hl.bind(
    mainMod .. " + right",
    hl.dsp.focus({ direction = "r" })
)

hl.bind(
    mainMod .. " + up",
    hl.dsp.focus({ direction = "u" })
)

hl.bind(
    mainMod .. " + down",
    hl.dsp.focus({ direction = "d" })
)


-- -----------------------------------------------------
-- Move windows
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + SHIFT + left",
    hl.dsp.window.move({ direction = "l" })
)

hl.bind(
    mainMod .. " + SHIFT + right",
    hl.dsp.window.move({ direction = "r" })
)

hl.bind(
    mainMod .. " + SHIFT + up",
    hl.dsp.window.move({ direction = "u" })
)

hl.bind(
    mainMod .. " + SHIFT + down",
    hl.dsp.window.move({ direction = "d" })
)


-- -----------------------------------------------------
-- Move current workspace to another monitor
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + CTRL + left",
    hl.dsp.workspace.move({
        monitor = "l",
    })
)

hl.bind(
    mainMod .. " + CTRL + right",
    hl.dsp.workspace.move({
        monitor = "r",
    })
)


-- -----------------------------------------------------
-- Split layout
-- -----------------------------------------------------

-- Original disabled bind:
--
-- hl.bind(
--     mainMod .. " + H",
--     hl.dsp.layout("togglesplit")
-- )


-- -----------------------------------------------------
-- Workspaces 1-10
-- -----------------------------------------------------

for i = 1, 10 do
    local key = tostring(i % 10)

    hl.bind(
        mainMod .. " + " .. key,
        hl.dsp.focus({
            workspace = tostring(i),
        })
    )
end


-- -----------------------------------------------------
-- Move window to workspace 1-10
-- -----------------------------------------------------

for i = 1, 10 do
    local key = tostring(i % 10)

    hl.bind(
        mainMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({
            workspace = tostring(i),
        })
    )
end


-- -----------------------------------------------------
-- Workspace navigation
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + TAB",
    hl.dsp.focus({
        workspace = "+1",
    })
)

hl.bind(
    mainMod .. " + SHIFT + TAB",
    hl.dsp.focus({
        workspace = "-1",
    })
)


-- -----------------------------------------------------
-- Reload and restart
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + SHIFT + C",
    hl.dsp.exec_cmd("hyprctl reload")
)

hl.bind(
    mainMod .. " + SHIFT + R",
    hl.dsp.exec_cmd("pkill -x waybar; waybar")
)


-- -----------------------------------------------------
-- Exit Hyprland
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + SHIFT + E",
    hl.dsp.exit()
)


-- -----------------------------------------------------
-- Resize mode
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + R",
    hl.dsp.submap("resize")
)

hl.define_submap("resize", function()

    hl.bind(
        "left",
        hl.dsp.window.resize({
            x = -10,
            y = 0,
            relative = true,
        })
    )

    hl.bind(
        "right",
        hl.dsp.window.resize({
            x = 10,
            y = 0,
            relative = true,
        })
    )

    hl.bind(
        "up",
        hl.dsp.window.resize({
            x = 0,
            y = -10,
            relative = true,
        })
    )

    hl.bind(
        "down",
        hl.dsp.window.resize({
            x = 0,
            y = 10,
            relative = true,
        })
    )

    hl.bind(
        "escape",
        hl.dsp.submap("reset")
    )

    hl.bind(
        "RETURN",
        hl.dsp.submap("reset")
    )

end)


-- -----------------------------------------------------
-- Media controls
-- -----------------------------------------------------

hl.bind(
    "XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind(
    "XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    { locked = true }
)

hl.bind(
    "XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    { locked = true }
)


-- -----------------------------------------------------
-- Volume controls
-- -----------------------------------------------------

hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(
        "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
    ),
    { locked = true, repeating = true }
)

hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(
        "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
    ),
    { locked = true, repeating = true }
)

hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(
        "pactl set-sink-mute @DEFAULT_SINK@ toggle"
    ),
    { locked = true }
)


-- -----------------------------------------------------
-- Brightness controls
-- -----------------------------------------------------

hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl set +10%"),
    { locked = true, repeating = true }
)

hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl set 10%-"),
    { locked = true, repeating = true }
)


-- -----------------------------------------------------
-- Mouse binds
-- -----------------------------------------------------

hl.bind(
    mainMod .. " + mouse:272",
    hl.dsp.window.drag(),
    {
        mouse = true,
    }
)

hl.bind(
    mainMod .. " + mouse:273",
    hl.dsp.window.resize(),
    {
        mouse = true,
    }
)
