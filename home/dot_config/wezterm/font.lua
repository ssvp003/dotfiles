local M = {}

function M.setup(wezterm, config)
    -- font size
    config.font_size = 13

    -- font family
    config.font = wezterm.font_with_fallback({
        { family = "PlemolJP Console NF", weight = "Medium" },
        { family = "Symbols Nerd Font", weight = "Regular" },
    })
    config.allow_square_glyphs_to_overflow_width = "WhenFollowedBySpace"
    
    -- IME
    config.use_ime = true
end

return M
