return {
    "folke/snacks.nvim",
    opts = {
        bigfile = {
            enabled = true,
            notify = true,
            size = 1.5 * 1024 * 1024, -- 1.5MBを超えたファイルをbigfile扱い
            line_length = 1000, -- 1行の平均文字数が1000を超えたら対象（minifyされたJS/JSON対策）
        },
    },
}
