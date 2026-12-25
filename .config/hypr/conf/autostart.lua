hl.on("hyprland.start", function()
    -- Waybar
    hl.exec_cmd([[bash -c "sleep 2 && waybar"]])

    -- Wallpaper
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("~/.local/bin/set-wallpaper --restore")

    -- Notifications
    hl.exec_cmd("dunst")

    -- Password prompts for graphical apps that need admin rights
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    -- Auto lock and screen off (hypridle.conf)
    hl.exec_cmd("hypridle")

    -- Network / Bluetooth applets
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")

    -- Thunderbird → workspace 2
    hl.exec_cmd(
        "thunderbird",
        { workspace = "2 silent" }
    )

    -- Microsoft Teams PWA → workspace 2
    hl.exec_cmd(
        "gtk-launch chrome-ompifgpmddkgmclendfeacglnodjjndh-Default",
        { workspace = "2 silent" }
    )
end)
