return {
    "nvim-mini/mini.nvim",
    event = "VeryLazy",
    config = function(_, opts)
        local miniclue = require("mini.clue")

        local ok, keymaps = pcall(require, "config.keymaps")
        local custom_clues = (ok and type(keymaps) == "table" and keymaps.clues) or {}

        miniclue.setup({
            triggers = {
                -- Leader Key
                { mode = "n", keys = "<Leader>" },
                { mode = "x", keys = "<Leader>" },

                -- 組み込みの補完
                { mode = "i", keys = "<C-x>" },

                { mode = "n", keys = "d" },
                { mode = "x", keys = "d" },

                { mode = "n", keys = "c" },
                { mode = "x", keys = "c" },

                { mode = "n", keys = "y" },
                { mode = "x", keys = "y" },

                -- `g`
                { mode = "n", keys = "g" },
                { mode = "x", keys = "g" },

                -- マーク(`'` `` ` ``)
                { mode = "n", keys = "'" },
                { mode = "n", keys = "`" },
                { mode = "x", keys = "'" },
                { mode = "x", keys = "`" },

                -- レジスタ(`"`)
                { mode = "n", keys = '"' },
                { mode = "x", keys = '"' },
                { mode = "i", keys = "<C-r>" },
                { mode = "c", keys = "<C-r>" },

                -- ウィンドウ操作
                { mode = "n", keys = "<C-w>" },

                -- `z`
                { mode = "n", keys = "z" },
                { mode = "x", keys = "z" },
            },

            clues = {
                -- 組み込みキーの標準ヒント
                miniclue.gen_clues.builtin_completion(),
                miniclue.gen_clues.g(),
                miniclue.gen_clues.marks(),
                miniclue.gen_clues.registers(),
                miniclue.gen_clues.windows(),
                miniclue.gen_clues.z(),

                -- keymaps.lua
                custom_clues,
            },

            window = {
                delay = 300,
                config = {
                    width = "auto",
                    border = "rounded",
                },
            },
        })
        return opts
    end,
}
