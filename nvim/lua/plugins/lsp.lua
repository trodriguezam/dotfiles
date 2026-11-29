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
      require("mason-lspconfig").setup({
        ensure_installed = vim.tbl_keys(servers),
        automatic_enable = true,
      })

      for name, cfg in pairs(servers) do
        if next(cfg) ~= nil then
          vim.lsp.config(name, cfg)
        end
      end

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
