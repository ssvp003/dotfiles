return {
    "mikavilpas/yazi.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = {
        { "nvim-lua/plenary.nvim", lazy = true },
    },
    opts = {
        open_for_directories = true,
        floating_window_scaling_factor = 1.0,
        yazi_floating_window_border = "rounded",
        keymaps = {
            show_help = "<f1>",
        },
    },
}
