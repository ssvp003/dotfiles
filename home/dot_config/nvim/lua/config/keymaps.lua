
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- KeyMaps
local map = vim.keymap.set
map("n", "<Leader>w", "<cmd>write<CR>", { desc = "Write" })
map("n", "q", "<cmd>quit<CR>", { desc = "Quit" })
map("n", "<Leader>q", "<cmd>quit<CR>", { desc = "Quit" })
map("n", "<cmd>:", function() Snacks.input.input() end, { desc = "cmd"})
map("n", "<Leader>s", function() Snacks.picker.smart() end, { desc = "Smart Search" })
map("n", "<Leader>;", function() Snacks.dashboard() end, { desc = "Dashboard" })

-- Help
map("n", "<Leader>hh", function() Snacks.picker.help() end, { desc = "Help" })
map("n", "<Leader>hk", function() Snacks.picker.keymaps() end, { desc = "Keymaps" })
map("n", "<Leader>hd", "<cmd>help<CR>", { desc = "Documents" })

-- Align
map({ "n", "x" }, "<Leader>as", function() require("mini.splitjoin").toggle() end, { desc = "Split" })

-- File
map("n", "<Leader>fe", "<cmd>Yazi<CR>", { desc = "Explorer" })
map("n", "<Leader>ff", function() Snacks.picker.files() end, { desc = "Find" })
map("n", "<Leader>fg", function() Snacks.picker.grep() end, { desc = "Grep" })
map("n", "<Leader>fb", function() Snacks.picker.buffer() end, { desc = "Buffer" })
map("n", "<Leader>fh", function() require("mini.pick").builtin.help() end, { desc = "Help" })
map({ "n", "x" }, "<Leader>ar", function() require("mini.align").operator({ preview = true, modifiers = { justify = "right", }, }) end, { desc = "Right" })
map({ "n", "x" }, "<Leader>al", function() require("mini.align").operator({ preview = true, modifiers = { justify = "left", }, }) end, { desc = "Left" })

-- Git
map("n", "<Leader>gg", ":Git", { desc = "Git Command" })
map("n", "<Leader>gs", function() Snacks.picker.git_status() end, { desc = "Status" })
map("n", "<Leader>gc", "<CMD>Git commit<CR>", { desc = "Commit" })
map("n", "<Leader>gl", function() Snacks.lazygit() end, { desc = "Lazygit" })
map("n", "<Leader>gh", function() Snacks.picker.git_log() end, { desc = "History" })
map("n", "<Leader>gp", function() require("mini.diff").toggle_overlay(0) end, { desc = "Preview" })
map({ "n", "x" }, "<Leader>gr", function() require("mini.diff").operator("reset") end, { desc = "Reset Hunk" })
map({ "n", "x" }, "<Leader>ga", function() require("mini.diff").operator("apply") end, { desc = "Apply Hunk" })
map("n", "]c", function() require("mini.diff").goto_hunk("next") end, { desc = "Next Git Hunk" })
map("n", "[c", function() require("mini.diff").goto_hunk("prev") end, { desc = "Prev Git Hunk" })

-- Notify
map("n", "<Leader>nh", function() Snacks.notifier.show_history() end, { desc = "History" })
map("n", "<Leader>nd", function() Snacks.notifier.hide() end, { desc = "Dismiss All" })

-- Terminal
map({"n", "t"}, "<Leader>t", function() Snacks.terminal.toggle() end, { desc = "Terminal" })

-- LSP
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
    callback = function(args)
        local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
        end

        map("n", "<Leader>lgd", vim.lsp.buf.definition, "Definition")
        map("n", "<Leader>lgr", vim.lsp.buf.references, "References")
        map("n", "<Leader>lK", vim.lsp.buf.hover, "ホバー表示")
        map("n", "<Leader>lrn", vim.lsp.buf.rename, "Rename")
        map({"n", "v"}, "<Leader>lca", vim.lsp.buf.code_action, "Code Action")
    end,
})
map("n", "<Leader>ld", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
map("n", "<Leader>ls", function() Snacks.picker.lsp_symbols() end, { desc = "Symbols" })

-- Edit
map("n", "<Leader>/", function()
    return require("mini.comment").operator() .. "_"
end, { expr = true, desc = "Toggle comment line" })
map("x", "<Leader>/", function()
    return require("mini.comment").operator("visual")
end, { expr = true, desc = "Toggle comment section" })
map({ "n", "x" }, "sa", function() require("mini.surround").add("normal") end, { desc = "Add" })
map("n", "sd", function() require("mini.surround").delete() end, { desc = "Delete" })
map("n", "sr", function() require("mini.surround").replace() end, { desc = "Replace" })
map("n", "sfr", function() require("mini.surround").find({ search_method = "cover_or_next" }) end, { desc = "Find Right" })
map("n", "sfl", function() require("mini.surround").find({ search_method = "cover_or_prev" }) end, { desc = "Find Left" })
map("n", "sh", function() require("mini.surround").highlight() end, { desc = "Highlight" })
map("n", "sn", function() require("mini.surround").update_n_lines() end, { desc = "検索行数の変更" })

-- Move
map("x", "<M-Left>", function() require("mini.move").move_selection("left") end, { desc = "選択範囲を左に移動" })
map("x", "<M-Right>", function() require("mini.move").move_selection("right") end, { desc = "選択範囲を右に移動" })
map("x", "<M-Up>", function() require("mini.move").move_selection("up") end, { desc = "選択範囲を上に移動" })
map("x", "<M-Down>", function() require("mini.move").move_selection("down") end, { desc = "選択範囲を下に移動" })

map("n", "<M-Left>", function() require("mini.move").move_line("left") end, { desc = "行を左に移動" })
map("n", "<M-Right>", function() require("mini.move").move_line("right") end, { desc = "行を右に移動" })
map("n", "<M-Up>", function() require("mini.move").move_line("up") end, { desc = "行を上に移動" })
map("n", "<M-Down>", function() require("mini.move").move_line("down") end, { desc = "行を下に移動" })


-- Edit
map("n", "<Leader>er", function() require("rip-substitute").sub() end, { desc = "Replace" })


return {
    clues = {
        -- Normal mode
        { mode = "n", keys = "<Leader>h", desc = "Help" },
        { mode = "n", keys = "s", desc = "Surround" },
        { mode = "n", keys = "<Leader>f", desc = "Files" },
        { mode = "n", keys = "<Leader>l", desc = "LSP" },
        { mode = "n", keys = "<Leader>lg", desc = "Go to" },
        { mode = "n", keys = "<Leader>s", desc = "Search" },
        { mode = "n", keys = "<Leader>a", desc = "Align" },
        { mode = "n", keys = "<Leader>e", desc = "Edit" },
        { mode = "n", keys = "<Leader>g", desc = "Git" },
        { mode = "n", keys = "<Leader>n", desc = "Notify" },

        -- Visual mode
        { mode = "x", keys = "<Leader>a", desc = "Align" },
        { mode = "x", keys = "<Leader>g", desc = "Git" },
    },
}
