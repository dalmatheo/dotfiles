-- Only needed if ecosystem.enforce_permissions = true:
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

local function configure_hyprsplit()
    pcall(hl.config, {
        plugin = {
            hyprsplit = {
                count = 5,
                keep_focused = true,
                enable_persistent_workspaces = true,
            },
        },
    })
end

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpm reload -n")
end)

if hl.plugin.hyprsplit then
    configure_hyprsplit()
else
    local attempts = 0
    local timer
    timer = hl.timer(function()
        attempts = attempts + 1
        if hl.plugin.hyprsplit then
            configure_hyprsplit()
            timer:stop()
        elseif attempts >= 20 then
            timer:stop()
        end
    end, { timeout = 150, type = "interval" })
end
