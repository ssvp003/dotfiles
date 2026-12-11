return {
    -- Color Scheme
    {
        "ssvp003/ayu-mirage.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("ayu").setup({
                mirage = true,
                terminal = true,
            })
            require("ayu").colorscheme()
        end,
    },
}
