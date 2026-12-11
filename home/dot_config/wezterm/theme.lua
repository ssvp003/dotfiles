local M = {}

function M.setup(wezterm, config)
    -- カラー設定
    config.default_cursor_style = "BlinkingBlock"
    config.cursor_blink_rate = 500
    config.cursor_blink_ease_in = "Constant"
    config.cursor_blink_ease_out = "Constant"
    config.colors = { 
        background = "#1f2430",
        foreground = "#cccac2",
        cursor_bg = "#D76412",
        cursor_border = "#1f2430",
        selection_bg = "#4F82B9",
        selection_fg = "#cccac2",

        ansi = {
            "#262626", -- black
            "#FA3232", -- red
            "#0DBC79", -- green
            "#E8BD1D", -- yellow
            "#3B78FF", -- blue
            "#A347BA", -- purple
            "#00AAAA", -- cyan
            "#B0B0B0", -- white
        },

        brights = {
            "#666666", -- brightBlack
            "#FF5B5B", -- brightRed
            "#23D18B", -- brightGreen
            "#FFCF1F", -- brightYellow
            "#6F9CFF", -- brightBlue
            "#DFBFFF", -- brightPurple
            "#55FFFF", -- brightCyan
            "#FFFFFF", -- brightWhite
        },
    }

    config.colors.tab_bar = {
        background = "#242936",
    }
end

return M
