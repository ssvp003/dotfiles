return {
    "nvim-mini/mini.nvim",
    keys = function()
        return require("config.keymaps").mini_ai
    end,
    opts = function(_, opts)
        require("mini.ai").setup({
            n_lines = 500,
        })
        return opts
    end,
}
