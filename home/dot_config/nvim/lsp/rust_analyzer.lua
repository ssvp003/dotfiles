return {
    settings = {
        ["rust_analyzer"] = {
            check = {
                command = "clippy",
            },

             cargo = {
                allFeatures = true,
            },
            
            -- インレイヒント（型や引数名の仮想テキスト表示）の設定
            inlayHints = {
                bindingModeHints = { enable = false },
                chainingHints = { enable = true },
                closingBraceHints = { enable = true, minLines = 25 },
                closureReturnTypeHints = { enable = "never" },
                lifetimeElisionHints = { enable = "never" },
                parameterHints = { enable = true },
                typeHints = { enable = true },
            },
            
            -- プロシージャルマクロの展開を有効化
            procMacro = {
                enable = true,
            },
        },
    },
}
