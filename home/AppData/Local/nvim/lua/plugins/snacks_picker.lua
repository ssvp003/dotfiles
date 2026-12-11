return {
    "folke/snacks.nvim",
    opts = {
        picker = {
            enabled = true,
            matcher = {
                fuzzy = true,
                smartcase = true,
                ignorecase = true,
                frecency = true,
            },

            layout = {
                cycle = true,
                preset = function()
                    return vim.o.columns >= 120 and "default" or "vertical"
                end,
            },

            sources = {
                -- fd
                files = {
                    hidden = true,
                    ignored = false,
                    exclude = { ".git", "node_modules" },
                },

                -- rg
                grep = {
                    hidden = true,
                },

                buffers = {
                    current = false,
                },
            },

            -- picker内のキー操作
            win = {
                input = {
                    keys = {
                        ["<Esc>"] = { "close", mode = { "n", "i" }},
                    },
                },
            },
        },
    },
}
