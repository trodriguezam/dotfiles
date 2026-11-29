-- gitsigns: git signs in the sign column and actions on each hunk.
return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = {
      add = { text = "▎" },
      change = { text = "▎" },
      delete = { text = "" },
      topdelete = { text = "" },
      changedelete = { text = "▎" },
      untracked = { text = "▎" },
    },
    current_line_blame = false,
    current_line_blame_opts = { virt_text_pos = "eol", delay = 300 },
    on_attach = function(bufnr)
      local gs = require("gitsigns")
      local function map(mode, l, r, desc)
        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
      end

      map("n", "]h", function()
        if vim.wo.diff then return "]h" end
        vim.schedule(function() gs.nav_hunk("next") end)
        return "<Ignore>"
      end, "Next hunk")

      map("n", "[h", function()
        if vim.wo.diff then return "[h" end
        vim.schedule(function() gs.nav_hunk("prev") end)
        return "<Ignore>"
      end, "Previous hunk")

      map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
      map("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
      map("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
      map("n", "<leader>gd", gs.diffthis, "Diff file")
      map("n", "<leader>gb", gs.toggle_current_line_blame, "Toggle line blame")
    end,
  },
}
