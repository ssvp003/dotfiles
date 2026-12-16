-- Option
local opt = vim.opt

opt.number = true             -- 行番号
opt.relativenumber = false    -- 相対行番号
opt.cursorline = true         -- カーソル行の強調表示
opt.termguicolors = true      -- 24bitカラーの有効化
opt.signcolumn = "yes"        -- 診断の印の列を常に出す(画面の横揺れ防止)

opt.expandtab = true          -- <Tab>を<Space>に変換
opt.shiftwidth = 4            -- 自動インデントの幅
opt.tabstop = 2               -- <Tab>の表示幅
opt.smartindent = true        -- 改行時のインデント調整

opt.ignorecase = true         -- 検索で大文字・小文字を区別しない
opt.smartcase = true          -- 大文字を含む時のみ区別する
opt.hlsearch = true           -- 検索一致の強調表示

opt.clipboard = "unnamedplus" -- OSのクリップボードと共有
opt.undofile = true           -- ファイル閉じてもアンドゥ履歴を保持
opt.helplang = { "ja" } -- ヘルプの日本語化
opt.splitright = true         -- ":vsplit"で右に開く
opt.splitbelow = true         -- ":split"で下に開く
opt.scrolloff = 5             -- カーソルの上下５行をスクロール
opt.updatetime = 300          -- 待機時間(ミリ秒)
opt.spell = true              -- 標準スペルチェッカー
opt.spelllang = { "en_us" }
opt.completeopt = {"menuone", "noselect", "popup"} -- 補完メニューの挙動
