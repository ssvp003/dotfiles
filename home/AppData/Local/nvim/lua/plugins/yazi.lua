return {
  "mikavilpas/yazi.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = {
    -- { "nvim-lua/plenary.nvim", lazy = true },
    "folke/snacks.nvim",
  },

  init = function()
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
  end,

  opts = {
    open_for_directories = true,

    floating_window_scaling_factor = 1.0,
    yazi_floating_window_border = "rounded",

    integrations = {
      grep_in_directory = "snacks.picker",
      grep_in_selected_files = "snacks.picker",
    },
    
    keymaps = {
      show_help = "<f1>",
    },
  },
}
