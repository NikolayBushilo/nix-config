-- CURSOR THEME
hl.env("XCURSOR_THEME", "Banana")
hl.env("XCURSOR_SIZE", "24")

hl.config({
    general = {
        layout = "dwindle",
        border_size = 4,
        gaps_out = 0,
        gaps_in = 0,
        resize_on_border = true,
        no_focus_fallback = true,

        col = {
            active_border = "#F45A27",
        },
    },

    dwindle = {
        force_split = 2,
    },

    ecosystem = {
        no_donation_nag = true,
        no_update_news = true,
    },

    cursor = {
        persistent_warps = true,
        warp_on_change_workspace = 1,
    },

    input = {
        kb_layout = "us",
        kb_variant = "euro",
        -- kb_options = "caps:swapescape,compose:ralt",
        kb_options = "compose:menu",
        accel_profile = "flat",
        natural_scroll = false,

        touchpad = {
            natural_scroll = true,
            drag_lock = 1,
        },
    },

    binds = {
        workspace_center_on = 1,
    },
})

