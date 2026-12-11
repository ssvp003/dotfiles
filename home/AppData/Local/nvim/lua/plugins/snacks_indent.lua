return {
    "folke/snacks.nvim",
    opts = {
        indent = {
            enabled = true,
            indent = {
                only_scope = true,
                only_current = true,
            },
            animate = {
                enabled = false,
                style = "out",
            },
            scope = {
                enabled = true,
                char = "│",
                underline = false,
            },
            chunk = {
                enabled = false,
                only_current = true,
                char = {
                    corner_top = "╭",
                    corner_bottom = "╰",
                    horizontal = "─",
                    vertical = "│",
                    arrow = ">",
                },
            },
        },
    },
}
