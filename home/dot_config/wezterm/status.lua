local M = {}

function M.setup(wezterm, config)
    config.enable_tab_bar = true
    config.tab_bar_at_bottom = true
    config.use_fancy_tab_bar = false
    config.hide_tab_bar_if_only_one_tab = false
    config.show_new_tab_button_in_tab_bar = false
    
    wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
        return ""
    end)

    wezterm.on("update-status", function(window, pane)
        local workspace = window:active_workspace()
        local time = wezterm.strftime("%H:%M")
        local leader = ""
        if window:leader_is_active()
        then
            leader = "LEADER"
        end

        -- left
        window:set_left_status(wezterm.format({
            { Background = { Color = "#242936" }},
            { Foreground = { Color = "#CCCAC2" }},
            { Attribute = { Intensity = "Bold" }},

            { Text = " " .. workspace .. " " },
        }))
        
        -- right
        window:set_right_status(wezterm.format({
            { Background = { Color = "#242936" }},
            { Foreground = { Color = "#CCCAC2" }},

            { Text = " " .. leader .. " "},
            { Text = "   " .. time .. " "},
        }))
    end)
end

return M
