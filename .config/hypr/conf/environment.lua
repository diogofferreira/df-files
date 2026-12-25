-- GTK
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
-- No GTK_THEME here: it stops open apps from following set-wallpaper

-- Qt
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_STYLE_OVERRIDE", "kvantum")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")

-- Lutris / Wine
hl.env("WINEDLLOVERRIDES", "winemenubuilder=")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "mesa")
hl.env("WINE_DISABLE_VULKAN_OPWR", "1")

-- Cursor
hl.env("XCURSOR_THEME", "breeze-cursors")
hl.env("XCURSOR_SIZE", "26")
