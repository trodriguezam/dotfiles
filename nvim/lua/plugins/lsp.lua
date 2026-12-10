-- LSP: mason installs the servers, mason-lspconfig enables them and
-- vim.lsp.config passes each one its own settings.
local servers = {
	ruff = {},
	basedpyright = {
		settings = {
			basedpyright = {
				analysis = {
					typeCheckingMode = "standard",
					diagnosticSeverityOverrides = {
						reportAny = "none",
						reportExplicitAny = "none",
						reportUnknownMemberType = "none",
						reportUnknownVariableType = "none",
						reportUnknownArgumentType = "none",
						reportUnknownParameterType = "none",
						reportUnknownLambdaType = "none",
						reportMissingTypeStubs = "none",
						reportAttributeAccessIssue = "none",
					},
				},
			},
		},
	},
	ts_ls = {},
	html = {},
	cssls = {},
	tailwindcss = {},
	lua_ls = {
		settings = {
			Lua = {
				diagnostics = { globals = { "vim" } },
				workspace = { checkThirdParty = false },
				telemetry = { enable = false },
			},
		},
	},
	zls = {
		settings = {
			enable_snippets = false,
		},
	},
}

return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"mason-org/mason-lspconfig.nvim",
		},
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local mason_servers = vim.tbl_filter(function(name)
				return name ~= "zls" -- compatibility reasons with nightly build
			end, vim.tbl_keys(servers))

			require("mason-lspconfig").setup({
				ensure_installed = mason_servers,
				automatic_enable = true,
			})
			for name, cfg in pairs(servers) do
				if next(cfg) ~= nil then
					vim.lsp.config(name, cfg)
				end
			end

      vim.lsp.enable("zls") -- Not installed by Mason, so automatic_enable doesn't work

			vim.diagnostic.config({
				virtual_text = false,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "●",
						[vim.diagnostic.severity.WARN] = "●",
						[vim.diagnostic.severity.INFO] = "●",
						[vim.diagnostic.severity.HINT] = "●",
					},
				},
				float = { border = "rounded", source = true },
			})
		end,
	},
}
