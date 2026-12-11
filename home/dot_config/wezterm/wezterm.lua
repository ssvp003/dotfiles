local wezterm = require "wezterm"
local config = wezterm.config_builder()

-- 設定の自動適応
require("appearance").setup(wezterm, config)
require("theme").setup(wezterm, config)
require("font").setup(wezterm, config)
require("keybinds").setup(wezterm, config)
require("status").setup(wezterm, config)
require("workspace").setup(wezterm, config)
config.automatically_reload_config = true


-- 起動時のウィンドウ設定
config.initial_cols = 150
config.initial_rows = 35
config.default_prog = { 'pwsh.exe' }
config.audible_bell = "Disabled"
config.window_decorations = "RESIZE"
config.max_fps = 120
config.term = "xterm-256color" 


-- WSL
config.wsl_domains = wezterm.default_wsl_domains()


-- Finally, return the configuration to wezterm:
return config
