-- oil.nvim: edit directories as buffers.

-- Git-ignored entries per directory, to dim them in the listing.
local ignored_cache = {}

local function ignored_in(dir)
  if ignored_cache[dir] then return ignored_cache[dir] end
  local set = {}
  local lines = vim.fn.systemlist({
    "git", "-C", dir, "ls-files", "--others", "--ignored", "--exclude-standard", "--directory",
  })
  if vim.v.shell_error == 0 then
    for _, line in ipairs(lines) do
      local name = line:gsub("/$", "")
      if not name:find("/") then set[name] = true end -- only this level
    end
  end
  ignored_cache[dir] = set
  return set
end

local function highlights()
  vim.api.nvim_set_hl(0, "OilDir", { fg = "#7fbbb3", bold = true })
  vim.api.nvim_set_hl(0, "OilDirIcon", { fg = "#7fbbb3" })
  vim.api.nvim_set_hl(0, "OilGitIgnored", { fg = "#4f585e" })
end
highlights()
vim.api.nvim_create_autocmd("ColorScheme", { callback = highlights })

vim.api.nvim_create_autocmd("User", {
  pattern = "OilEnter",
  callback = function() ignored_cache = {} end,
})

return {
  "stevearc/oil.nvim",
  dependencies = { "echasnovski/mini.icons" },
  lazy = false, -- replaces netrw on `nvim .`
  keys = {
    { "<leader>e", function() require("oil").toggle_float() end, desc = "File explorer (float)" },
    { "-", "<cmd>Oil<CR>", desc = "File explorer" },
  },
  opts = {
    default_file_explorer = true,
    delete_to_trash = true,
    skip_confirm_for_simple_edits = true,
    columns = { "icon" },
    win_options = {
      signcolumn = "no",
      number = false,
      relativenumber = false,
      cursorcolumn = false,
      foldcolumn = "0",
      spell = false,
      list = false,
      conceallevel = 3,
      concealcursor = "nvic",
    },
    view_options = {
      show_hidden = true,
      is_always_hidden = function(name)
        return name == ".." or name == ".git"
      end,
      highlight_filename = function(entry, _, _, _, bufnr)
        local dir = require("oil").get_current_dir(bufnr)
        if dir and ignored_in(dir)[entry.name] then
          return "OilGitIgnored"
        end
      end,
    },
    float = {
      padding = 3,
      max_width = 0.45,
      max_height = 0.65,
      border = "rounded",
      win_options = { winblend = 0 },
    },
    keymaps = {
      -- <C-h>/<C-l> stay as split navigation (core/keymaps.lua)
      ["<C-h>"] = false,
      ["<C-l>"] = false,
      ["<C-s>"] = { "actions.select", opts = { vertical = true } },
      ["q"] = { "actions.close", mode = "n" },
      ["<Esc>"] = { "actions.close", mode = "n" },
    },
  },
}
