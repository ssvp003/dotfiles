return {
    "folke/snacks.nvim",
    opts = {
        terminal = {
            win = {
                position = "float",
                border = "rounded",
                width = 0.85,
                height = 0.85,
                -- local
                keys = {},
            },
        },
    },
    keys = {
      {
        "<M-d>",
        function()
          Snacks.terminal("lazydocker", {
            win = {
              position = "float",
              border = "rounded",
              width = 0.9,
              height = 0.9,
            },
          })
        end,
        desc = "lazydocker",
      },
    },

}
