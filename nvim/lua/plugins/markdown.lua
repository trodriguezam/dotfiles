-- render-markdown: markdown rendered inside the buffer.
return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.icons" },
  opts = {
    render_modes = true,
    heading = {
      position = "inline",
      width = "block",
      icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
    },
    code = {
      style = "normal",
      width = "block",
      left_pad = 2,
      right_pad = 2,
      min_width = 45,
    },
    pipe_table = { preset = "round" },
    checkbox = {
      unchecked = { icon = "󰄱 " },
      checked = { icon = "󰱒 " },
    },
  },
}
