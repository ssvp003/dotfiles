return {
    -- LSP本体
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            {
                "mason-org/mason.nvim",
                cmd = "Mason",
                opts = {},
            },
            "mason-org/mason-lspconfig.nvim",
            "WhoIsSethDaniel/mason-tool-installer.nvim",
            "saghen/blink.cmp",
        },

        config = function()
            -- 全LSP共通の設定
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })

            require("mason").setup()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",  -- Lua
                    "ts_ls",   -- TypeScript
                    "html",    -- HTML
                    "pyright", -- Python
                    -- "gopls",   -- Go
                    "bashls",  -- ShellScripts
                    "rust_analyzer", -- Rust
                    "marksman", -- Markdown
                    "clangd",  -- C/C++
                    "jdtls",    -- Java
                    "jsonls",  -- JSON
                    "yamlls",   -- YAML
                    "taplo",    -- TOML
                    "lemminx",  -- XML
                },
                automatic_enable = {
                    exclude = { "jdtls" },
                },
            })

            require("mason-tool-installer").setup({
                ensure_installed = {
                    -- ShellScripts
                    "shellcheck",
                    "shfmt",
                },
            })
        end,
    },

    -- Java専用プラグイン
    {
        "mfussenegger/nvim-jdtls",
        ft = "java",
    },
}
