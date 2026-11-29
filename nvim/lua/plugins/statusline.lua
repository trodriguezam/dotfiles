-- mini.statusline: status line.
return {
  "echasnovski/mini.statusline",
  lazy = false,
  dependencies = { "echasnovski/mini.icons" },
  opts = {
    use_icons = true,
    set_vim_settings = false,
    content = {
      active = function()
        local s = require("mini.statusline")
        local mode, mode_hl = s.section_mode({ trunc_width = 120 })
        local git = s.section_git({ trunc_width = 60 })
        local diff = s.section_diff({ trunc_width = 90 })
        if diff:match("%-%s*$") or diff == "" then
          diff = ""
        end
        local diagnostics = s.section_diagnostics({ trunc_width = 75, icon = "" })
        local filename = "%f%m%r"
        local location = "%l:%v"

        return s.combine_groups({
          { hl = mode_hl, strings = { mode } },
          { hl = "MiniStatuslineDevinfo", strings = { git, diff } },
          "%<",
          { hl = "MiniStatuslineFilename", strings = { filename } },
          "%=",
          { hl = "MiniStatuslineDevinfo", strings = { diagnostics } },
          { hl = "MiniStatuslineFileinfo", strings = { location } },
        })
      end,
    },
  },
}
