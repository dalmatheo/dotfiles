-- ###################
-- ### KEYBINDINGS ###
-- ###################

local mainMod = "SUPER"

-- Applications

hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(apps.terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(apps.browser))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(apps.fileManager))

hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(apps.launcher))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(apps.cliphist))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(apps.locker))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd('hyprshot -m region --output-folder "$HOME/Pictures/Screenshots"'))
hl.bind("Print", hl.dsp.exec_cmd('hyprshot -m output --output-folder "$HOME/Pictures/Screenshots"'))

-- Window modifiers

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + RETURN", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.window.close())

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

local function switch_ws(n)
    return function()
        if hl.plugin.hyprsplit then
            hl.plugin.hyprsplit.workspace(n)
        else
            hl.dispatch(hl.dsp.focus({ workspace = tostring(n) }))
        end
    end
end

local function move_ws(n)
    return function()
        if hl.plugin.hyprsplit then
            hl.plugin.hyprsplit.movetoworkspace(n)
        else
            hl.dispatch(hl.dsp.window.move({ workspace = tostring(n) }))
        end
    end
end

-- Switch workspaces
hl.bind(mainMod .. " + ampersand", switch_ws(1))
hl.bind(mainMod .. " + eacute", switch_ws(2))
hl.bind(mainMod .. " + quotedbl", switch_ws(3))
hl.bind(mainMod .. " + apostrophe", switch_ws(4))
hl.bind(mainMod .. " + parenleft", switch_ws(5))

-- Move window to workspace
hl.bind(mainMod .. " + SHIFT + ampersand", move_ws(1))
hl.bind(mainMod .. " + SHIFT + eacute", move_ws(2))
hl.bind(mainMod .. " + SHIFT + quotedbl", move_ws(3))
hl.bind(mainMod .. " + SHIFT + apostrophe", move_ws(4))
hl.bind(mainMod .. " + SHIFT + parenleft", move_ws(5))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
