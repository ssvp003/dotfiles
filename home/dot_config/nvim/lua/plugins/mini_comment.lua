return {
    "nvim-mini/mini.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
        require("mini.comment").setup({
            options = {
                custom_commentstring = nil,
                ignore_blank_line = false,
                start_of_line = false,
                pad_comment_parts = true,
            },

            mappings = {
                comment = "",
                comment_line = "",
                comment_visual = "",
                textobject = "",
            },
        })
        return opts
    end,
}
