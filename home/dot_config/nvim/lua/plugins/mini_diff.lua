return {
    "nvim-mini/mini.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = function(_, opts)
        require("mini.diff").setup({
            view = {
                style = "sign",
                signs = { add = "|", change = "|", delete = "_" },
            },

            mappings = {
                apply = "",
                reset = "",
                textobject = "",
                goto_first = "",
                goto_prev = "",
                goto_next = "",
                goto_last = "",
            },
        })
        return opts
    end,
}
