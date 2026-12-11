return {
    "nvim-mini/mini.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
        require("mini.align").setup({
             mappings = {
                 start = "",
                 start_with_preview = "",
             },

        })
        return opts
    end,
}
