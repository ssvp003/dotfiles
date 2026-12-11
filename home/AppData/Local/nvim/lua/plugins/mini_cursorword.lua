return {
    "nvim-mini/mini.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = function(_, opts)
        require("mini.cursorword").setup({
            delay = 100,
        })
        return opts
    end,
}
