return {
    "nvim-mini/mini.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
        require("mini.splitjoin").setup({
            mappings = {
                toggle = "",
                split = "",
                join = "",
            },
        })
        return opts
    end,
}
