return {
  "nvim-mini/mini.nvim",
   opts = function(_, opts)
    local hl_cache = {}

    local function get_hl_color(name, attr)
      local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
      return hl and hl[attr] or nil
    end

    local function ensure_mode_hls(mode_hl)
      local mode_bg = get_hl_color(mode_hl, "bg")
      local status_bg = get_hl_color("StatusLine", "bg")
      local filename_bg = get_hl_color("MiniStatuslineFilename", "bg")

      local end_hl = mode_hl .. "End"
      local cap_hl = mode_hl .. "Cap"
      local sig = table.concat({
        tostring(mode_bg),
        tostring(status_bg),
        tostring(filename_bg),
      }, ":")

      if hl_cache[mode_hl] ~= sig then
        vim.api.nvim_set_hl(0, end_hl, { fg = mode_bg, bg = status_bg })
        vim.api.nvim_set_hl(0, cap_hl, { fg = mode_bg, bg = filename_bg })
        hl_cache[mode_hl] = sig
      end

      return end_hl, cap_hl
    end

    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("MiniStatuslineCustomHl", { clear = true }),
      callback = function()
        hl_cache = {}
      end,
    })

    require("mini.statusline").setup({
      use_icons = true,
      content = {
        active = function()
          local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 0 })
          mode = mode:upper()

          local filename = MiniStatusline.section_filename({ trunc_width = 140 })
          local fileinfo = MiniStatusline.section_fileinfo({ trunc_width = 9999 })

          local end_hl, cap_hl = ensure_mode_hls(mode_hl)

          local right_status = string.format(
            "%%#%s#%%#%s# %s %%#%s#%%#%s# %%l:%%v %%#%s#%%#%s# %%L %%#%s#",
            cap_hl,
            mode_hl,
            fileinfo,
            cap_hl,
            cap_hl,
            cap_hl,
            mode_hl,
            end_hl
          )

          return MiniStatusline.combine_groups({
            { hl = mode_hl, strings = { mode } },
            "%<",
            { hl = "MiniStatuslineFilename", strings = { filename } },
            "%=",
            right_status,
          })
        end,
        inactive = nil,
      },
    })

    return opts
  end,
}
