return {
    "nvim-mini/mini.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
        require("mini.move").setup({
            mappings = {
                left = "",
                right = "",
                down = "",
                up = "",
                line_left = "",
                line_right = "",
                line_down = "",
                line_up = "",
            },
        })
        return opts
    end,
}
