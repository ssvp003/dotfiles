local M = {}

function M.setup(wezterm, config)
    local mux = wezterm.mux
    
    wezterm.on('gui-startup', function(cmd)
        -- wezterm
        local args_main = cmd or {}
        args_main.workspace = "WezTerm"
        local tab, left_1_pane, window = mux.spawn_window(args_main)
        local right_1_pane = left_1_pane:split
        {
            direction = 'Right',
            size = 0.5,
            args = { 'pwsh.exe', '-NoExit', '-Command', 'genact' },
        }
        local right_2_pane = right_1_pane:split
        {
            direction = 'Bottom',
            size = 0.5,
            args = { 'pwsh.exe', '-NoExit', '-Command', 'btm' },
        }
        left_1_pane:activate()

        -- 2by3
        -- local args_2by3 = cmd or {}
        -- args_2by3.workspace = "2by3"
        -- local tab, left_pane, window = mux.spawn_window(args_2by3)
        -- local right_pane = left_pane:split
        -- {
            -- direction = 'Right',
            -- size = 0.5,
        -- }
        -- local right_bottom_pane = right_pane:split
        -- {
            -- direction = 'Bottom',
            -- size = 0.5,
        -- }
        -- left_pane:activate()

        -- 2x2（4ペイン構成）
        -- local tab_2x2, top_left, window_2x2 = mux.spawn_window {
            -- workspace = '2x2',
        -- }
        -- local top_right = top_left:split {
            -- direction = 'Right',
            -- size = 0.5,
        -- }
        -- local bottom_left = top_left:split {
            -- direction = 'Bottom',
            -- size = 0.5,
        -- }
        -- local bottom_right = top_right:split {
            -- direction = 'Bottom',
            -- size = 0.5,
        -- }
        -- top_left:activate()


        -- single
        -- mux.spawn_window
        -- {
            -- workspace = 'single',
        -- }

        -- 起動時のワークスペース
        mux.set_active_workspace 'WezTerm'
    end)
end

return M
