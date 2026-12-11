return {
    "nvim-mini/mini.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
        require("mini.surround").setup({
            mappings = {
                add = "",
                delete = "",
                find = "",
                find_left = "",
                highlight = "",
                replace = "",
                update_n_lines = "",
                suffix_last = "",
                suffix_next = "",
            },
        })
        return opts
    end,
};
