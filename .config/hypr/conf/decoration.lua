hl.config({
    decoration = {
        rounding = 10,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,

        blur = {
            enabled = true,
            size = 6,
            passes = 4,
            new_optimizations = true,
            ignore_opacity = true,
            xray = false,

            -- 8 = acrylic: curved edges that catch light, like a glass slab
            variant = 8,
            vibrancy = 0.5,
            -- Below 1 keeps text readable over white pages
            brightness = 0.8,
            acrylic = {
                -- 0: never show sharp text from the window behind
                clarity = 0,
            },
        },

        shadow = {
            enabled = true,
            range = 30,
            render_power = 3,
            color = "0x66000000",
        },
    },
})
