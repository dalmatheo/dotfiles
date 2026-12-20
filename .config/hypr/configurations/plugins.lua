local function file_exists(path)
    local f = io.open(path, "r")
    if f then
        f:close()
        return true
    end
    return false
end

local plugin_path = "/usr/lib/hyprland/libhyprsplit.so"
if not file_exists(plugin_path) then
    plugin_path = (os.getenv("HOME") or "") .. "/.local/lib/hyprland/libhyprsplit.so"
end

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

if file_exists(plugin_path) then
    hl.plugin.load(plugin_path)
    if hl.plugin.hyprsplit then
        configure_hyprsplit()
    else
        hl.timer(function()
            if hl.plugin.hyprsplit then
                configure_hyprsplit()
            end
        end, { timeout = 200, type = "oneshot" })
    end
end
