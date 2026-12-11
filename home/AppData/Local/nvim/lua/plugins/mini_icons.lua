return {
    "nvim-mini/mini.nvim",
    lazy = true,
    init = function()
        package.preload["nvim-web-devicons"] = function()
            require("mini.icons").mock_nvim_web_devicons()
            return package.loaded["nvim-web-devicons"]
        end
    end,

    opts = function(_, opts)
        require("mini.icons").setup({
            style = "glyph",
        })
        return opts
    end,   
}
