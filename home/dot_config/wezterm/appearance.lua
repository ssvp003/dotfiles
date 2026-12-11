local M = {}

function M.setup(wezterm, config)
    -- 背景透過
    config.window_background_opacity = 0.85
    config.macos_window_background_blur = 20
    -- config.win32_system_backdrop = "Mica"
    --
end

return M
