local function apply_profile(profile)
    for _, tag in ipairs(profile.tags) do
        hl.window_rule({
            match = profile.match,
            tag = "+" .. tag,
        })
    end
end

local window_profiles = {
    {
        match = { title = "kitty-float" },
        tags = { "utility", "no_rounding" },
    },
    {
        match = { class = "yad" },
        tags = { "float" },
    },
    {
        match = { title = "kitty-lazygit" },
        tags = { "utility" },
    },
    {
        match = { class = "^(steam)$" },
        tags = { "float" },
    },
    {
        match = { title = "Stats", class = "com.obsproject.Studio" },
        tags = { "float" },
    },
    {
        match = { class = "Godot" },
        tags = { "no_rounding" },
    },
    {
        match = { class = "mpv" },
        tags = { "utility", "no_rounding" },
    },
    {
        match = { title = ".* - YouTube.*" },
        tags = { "opaque" },
    },
    {
        match = { title = "YARG" },
        tags = { "opaque", "float" },
    },
    {
        match = { title = "^Minecraft\\*? [0-9]+\\.[0-9]+\\.[0-9]+$" },
        tags = { "game" },
    },
    {
        match = { class = "gamescope"},
        tags = { "game" },
    },
    {
        match = { class = "sonora" },
        tags = { "utility" },
    },
    {
        match = { title = "Bridge" },
        tags = { "utility" },
    },
    {
        match = { class = "org.kde.dolphin" },
        tags = { "utility" },
    },
    {
        match = { class = "org.kde.ark" },
        tags = { "utility" },
    },
    {
        match = { class = "org.vinegarhq.Sober" },
        tags = { "game" },
    },
    {
        match = { class = "Spotify" },
        tags = { "utility" },
    },
    {
        match = { title = "Unreal Launcher" },
        tags = { "utility" },
    },
    {
        match = { initial_title = "HyprFM" },
        tags = { "utility" },
    },
    {
        match = { class = "com.notion.app.desktop.notion" },
        tags = { "float", "scratchpad" },
    },
}


for _, profile in ipairs(window_profiles) do
    apply_profile(profile)
end

return window_profiles
