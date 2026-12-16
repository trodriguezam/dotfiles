-- blink.cmp: completion.
return {
	"saghen/blink.cmp",
	dependencies = { "rafamadriz/friendly-snippets" },
	version = "*",
	event = { "InsertEnter", "CmdlineEnter" },
	opts = {
		keymap = { preset = "default" },
		appearance = { nerd_font_variant = "mono" },
		completion = {
			documentation = {
				auto_show = true,
				auto_show_delay_ms = 200,
				window = { border = "rounded" },
			},
			menu = { border = "rounded" },
			list = {
				selection = { preselect = false, auto_insert = true },
			},
		},
		signature = {
			enabled = true,
			window = { border = "rounded" },
		},
		sources = {
			default = { "lsp", "path" },
			providers = {
				path = { fallbacks = {} },
				lsp = {
					fallbacks = {},
					transform_items = function(_, items)
						local Snippet = require("blink.cmp.types").CompletionItemKind.Snippet
						return vim.tbl_filter(function(item)
							return item.kind ~= Snippet
						end, items)
					end,
				},
			},
		},
		fuzzy = { implementation = "prefer_rust_with_warning" },
	},
}
