return {
    "saghen/blink.cmp",
    version = "1.*", -- 安定版
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
        "rafamadriz/friendly-snippets",
        "xieyonn/blink-cmp-dat-word",
    },

    opts = {
        fuzzy = {
            implementation = "prefer_rust_with_warning",
        },
        -- 関数の引数ヒントの有効化
        signature = { enabled = true },

        keymap = {
            preset = "enter",

            ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        },

        completion = {
            menu = {
              draw = {
                columns = {
                  { "kind_icon" },
                  { "label", "label_description", gap = 1 },
                },
              },
            },

            accept = {
                auto_brackets = {
                    enabled = true,
                },
            },


            list = {
                max_items = 50,
                selection = {
                    preselect = false,
                    auto_insert = false,
                },
            },

            -- ドキュメントの自動表示
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 400,
            },
        },

        appearance = {
            nerd_font_variant = "mono",
        },

        sources = {
            default = {
                "lsp",
                "path",
                "snippets",
                "buffer",
                "datword"
            },

            providers = {
                datword = {
                    name = "Word",
                    module = "blink-cmp-dat-word",
                    min_keyword_length = 3,
                    score_offset = -5,
                    opts = {
                        paths = {
                            vim.fn.stdpath("config") .. "/src/google-10000-english-no-swears.txt",
                            vim.fn.stdpath("config") .. "/src/words_alpha.txt",
                        },

                        spellsuggest = true,
                    },
                },
            },
        },
         
        -- EXコマンド
        cmdline = {
            enabled = true,
            keymap = {
                preset = "enter",

                ["<Tab>"] = { "select_next", "fallback" },
            },

            sources = function()
                local cmd_type = vim.fn.getcmdtype()
                if cmd_type == "/" or cmd_type == "?"
                then
                    return { "buffer" }
                end

                if cmd_type == ":"
                then
                    return { "cmdline" }
                end

                return {}
            end,

            completion = {
                menu = {
                    auto_show = function()
                        return vim.fn.getcmdtype() == ":"
                    end,
                },

            },
        },
    },

    opts_extend = { "sources.default" },
}
