-- render-markdown: markdown rendered inside the buffer.
return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown" },
	dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.icons" },
	opts = {
		completions = { lsp = { enabled = true } },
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
			checked = { icon = "󰄵 " },
		},
		-- LSP floats (hover, signature help) are nofile buffers. The float is
		-- already a panel, so code keeps its syntax colors but no background:
		-- a block per signature and a chip per inline code look patchy there.
		overrides = {
			buftype = {
				nofile = {
					code = {
            disable_background = true,
            inline = false,
            left_pad = 0,
            right_pad = 0,
            min_width = 0,
          },
				},
			},
		},
	},
}
