-- everforest, with the terminal background showing through.
return {
  "neanias/everforest-nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("everforest").setup({
      background = "medium",
      transparent_background_level = 1,
      italics = false,
      disable_italic_comments = true,
      sign_column_background = "none",
      ui_contrast = "low",
      dim_inactive_windows = false,
      diagnostic_virtual_text = { enabled = false },
      on_highlights = function(hl)
        hl.NormalFloat.bg = "NONE"
        hl.FloatBorder.bg = "NONE"
      end,
    })
    vim.cmd.colorscheme("everforest")
  end,
}
