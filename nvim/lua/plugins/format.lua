-- conform.nvim: format on save and with <leader>fm.
-- :FormatOff / :FormatOn toggle it for the current buffer (! for all).
return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>fm",
      function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
      mode = { "n", "v" },
      desc = "Format",
    },
  },
  opts = {
    notify_on_error = true,
    notify_no_formatters = false,
    formatters_by_ft = {
      python = { "ruff_organize_imports", "ruff_format" },
      lua = { "stylua" },
      javascript = { "prettierd", "prettier", stop_after_first = true },
      typescript = { "prettierd", "prettier", stop_after_first = true },
      typescriptreact = { "prettierd", "prettier", stop_after_first = true },
      html = { "prettierd", "prettier", stop_after_first = true },
      css = { "prettierd", "prettier", stop_after_first = true },
      json = { "prettierd", "prettier", stop_after_first = true },
      yaml = { "prettierd", "prettier", stop_after_first = true },
      markdown = { "prettierd", "prettier", stop_after_first = true },
    },
    format_on_save = function(bufnr)
      local off = vim.b[bufnr].format_off
      if off == nil then off = vim.g.format_off end
      if off then return end
      return { timeout_ms = 1000, lsp_format = "fallback" }
    end,
  },
  init = function()
    vim.g.format_off = true -- off by default
    vim.api.nvim_create_user_command("FormatOff", function(args)
      if args.bang then vim.g.format_off = true else vim.b.format_off = true end
    end, { bang = true, desc = "Disable format on save (! = global)" })
    vim.api.nvim_create_user_command("FormatOn", function(args)
      if args.bang then vim.g.format_off = false else vim.b.format_off = false end
    end, { bang = true, desc = "Enable format on save (! = global)" })
  end,
}

