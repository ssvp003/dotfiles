return {
    "folke/snacks.nvim",
    opts = {
        dashboard = {
            enabled = true,
            preset = {
                keys = {
                    -- { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
                    { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
                    { icon = " ", key = "e", desc = "File Explorer", action = ":Yazi cwd" },
                    { icon = " ", key = "r", desc = "Recent File", action = ":lua Snacks.picker.recent()" },
                    { icon = " ", key = "t", desc = "Terminal", action = ":lua Snacks.terminal.toggle()" },
                    { icon = " ", key = "g", desc = "lazygit", action = ":lua Snacks.lazygit.open()" },
                    { icon = "󰒲 ", key = "L", desc = "lazy.nvim", action = ":Lazy" },
                    { icon = " ", key = "c", desc = "Config", action = function() Snacks.dashboard.pick("files", { cwd = vim.fn.stdpath("config") }) end, },
                    { icon = "󰩈 ", key = "q", desc = "Quit", action = ":qa" },
                }
            }
        },
    },
}
