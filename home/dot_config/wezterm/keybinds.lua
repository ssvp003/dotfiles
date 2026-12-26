local M = {}

function M.setup(wezterm, config)
    local act = wezterm.action

    -- デフォルトのキーバインドを無効化
    config.disable_default_key_bindings = true

    -- Leader Key
    config.leader = { key = "q", mods = "CTRL", timeout_milliseconds = 2000 }

    -- マウス操作
    config.mouse_bindings = {
        {
            event = { Drag = { streak = 1, button = 'Left' } },
            mods = 'CTRL',
            action = act.StartWindowDrag,
        },
    }

    -- キーボード操作
    config.keys = {
        -- ウィンドウを閉じる
        {
            key = 'd',
            mods = 'CTRL',
            action = act.CloseCurrentTab { confirm = false },
        },

        -- フルスクリーン
        {
          key = 'Enter',
          mods = 'ALT',
          action = act.ToggleFullScreen,
        },

        {
          key = '-',
          mods = 'ALT',
          action = act.DecreaseFontSize,
        },

        {
          key = '=',
          mods = 'ALT',
          action = act.IncreaseFontSize,
        },

        {
          key = '0',
          mods = 'ALT',
          action = act.ResetFontSize,
        },
        
        -- 最小化
        {
            key = 'm',
            mods = 'SUPER',
            action = act.Hide,
        },
        
        -- 選択した部分をコピー
        {
            key = 'c',
            mods = 'CTRL',
            action = wezterm.action_callback(function(window, pane)
                selection_text = window:get_selection_text_for_pane(pane)
                is_selection_active = string.len(selection_text) ~= 0
                if is_selection_active then
                    window:perform_action(wezterm.action.CopyTo('ClipboardAndPrimarySelection'), pane)
                else
                    window:perform_action(wezterm.action.SendKey{ key='c', mods='CTRL' }, pane)
                end
            end),
        },
        
        -- ペースト
        {
            key = 'v',
            mods = 'CTRL',
            action = act.PasteFrom('Clipboard'),
        },

        -- ドロップダウンメニュー
        {
            key = 'M',
            mods = 'CTRL|SHIFT',
            action = act.ShowLauncherArgs {
                flags = 'FUZZY|DOMAINS',
            },
        },

        {
            key = 'W',
            mods = 'CTRL|SHIFT',
            action = act.ShowLauncherArgs
            {
                flags = 'FUZZY|WORKSPACES',
            },
        },

        {
            key = '$',
            mods = 'LEADER',
            action = act.PromptInputLine
            {
                description = 'Workspace名: ',
                action = wezterm.action_callback(function(win, pane, line)
                    if line
                    then
                        wezterm.mux.rename_workspace(
                            wezterm.mux.get_active_workspace(),
                            line
                        )
                    end
                end),
            },
        },

        -- コマンドパレットを開く
        {
            key = "P",
            mods = "CTRL|SHIFT",
            action = wezterm.action.ActivateCommandPalette,
        },

        -- 再読み込み
        {
            key = "R",
            mods = "CTRL|SHIFT",
            action = wezterm.action.ReloadConfiguration,
        },
    }
end

return M
