hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@60.06",
    position = "0x0",
    scale = 1,
})

hl.monitor({
    output = "HDMI-A-1",
    -- 120 Hz needs High Speed HDMI cables on both sides of the switch. If the screen goes black, use 60.00
    mode = "1920x1080@119.98",
    position = "1920x0",
    scale = 1,
})
