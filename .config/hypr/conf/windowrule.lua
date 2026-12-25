-- Microsoft Teams
hl.window_rule({
    match = {
        class = [[^chrome-teams.*$]],
    },
    workspace = "2 silent",
})

hl.window_rule({
    match = {
        class = [[^chrome-ompifgpmddkgmclendfeacglnodjjndh.*$]],
    },
    workspace = "2 silent",
})

hl.window_rule({
    match = {
        title = [[^Microsoft Teams.*$]],
    },
    workspace = "2 silent",
})

-- DaVinci Resolve - keep modal dialogs visible and focused
hl.window_rule({
    match = {
        modal = true,
        xwayland = true,
    },
    float = true,
    center = true,
    focus_on_activate = true,
})

-- Flameshot multi-monitor fix
hl.window_rule({
    match = {
        class = "^(flameshot)$",
    },
    float = true,
    pin = true,
    rounding = 0,
    border_size = 0,
    monitor = "HDMI-A-1",
    move = "0 0",
    size = "(monitor_w*2) (monitor_h)",
})

-- Wallpaper picker (pick-wallpaper): small, on top in every workspace, bottom centre
hl.window_rule({
    match = {
        class = "^(wallpaper-picker)$",
    },
    float = true,
    pin = true,
    size = "520 220",
    move = "((monitor_w-520)/2) (monitor_h-260)",
})

-- Glass: blur whatever is behind the bar, launcher and notifications.
-- ignore_alpha skips the fully transparent areas around them. Text stays readable over
-- white pages because of the background opacity set in each app, so keep it at 0.7 or more.
for _, namespace in ipairs({ "waybar", "wofi", "notifications" }) do
    hl.layer_rule({
        match = {
            namespace = "^" .. namespace .. "$",
        },
        blur = true,
        ignore_alpha = 0.2,
        -- Nothing sits behind the bar: without xray it picks up glare from bright windows
        xray = namespace == "waybar",
    })
end
