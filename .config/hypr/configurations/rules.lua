-- #############
-- ### RULES ###
-- #############

hl.window_rule({
    name = "pwvucontrol-float",
    match = {
        class = "com.saivert.pwvucontrol"
    },
    float = true,
    size = { 400, 600 }
})

hl.window_rule({
    name = "blueman-float",
    match = {
        class = "blueman-manager"
    },
    float = true,
    size = { 400, 600 }
})

hl.window_rule({
    name = "nm-editor-float",
    match = {
        class = "nm-connection-editor"
    },
    float = true,
    size = { 400, 600 }
})

hl.window_rule({
    name = "silksong-no-vrr",
    match = { class = "^(steam_app_1030300|Hollow Knight Silksong)$" },
    no_vrr = true,
})
