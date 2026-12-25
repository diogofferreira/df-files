local function get_wal_color(name)
    local file = io.open(os.getenv("HOME") .. "/.cache/wal/colors-hyprland.conf", "r")

    if not file then
        return nil
    end

    for line in file:lines() do
        local value = line:match("^%$" .. name .. "%s*=%s*(.+)$")

        if value then
            file:close()
            return value
        end
    end

    file:close()
    return nil
end

local active_border = {
    colors = {
        get_wal_color("color6") or "rgba(78,83,107,0.8)",
        get_wal_color("color7") or "rgba(193,194,197,0.8)",
    },
    angle = 45,
}
-- color8 at 40%: color1 can be a strong colour that competes with the active border
local inactive_border = (get_wal_color("color8") or "rgba(89,93,109,0.8)"):gsub("[%d.]+%)$", "0.4)")

hl.config({
    general = {
        gaps_in = 10,
        gaps_out = 14,
        border_size = 2,

        ["col.active_border"] = active_border,
        ["col.inactive_border"] = inactive_border,

        layout = "dwindle",
        resize_on_border = true,
    },
})
