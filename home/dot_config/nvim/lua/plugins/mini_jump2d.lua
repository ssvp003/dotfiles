return {
  "nvim-mini/mini.nvim",
  opts = function (_, opts)
    require("mini.jump2d").setup({
      mappings = {
        start_jumping = "",
      },

      view = {
        dim = true,
        n_stops_ahead = 2,
      },
    })
    return opts
  end,
}
