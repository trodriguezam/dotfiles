-- fzf-lua: fuzzy finder to jump to files, text, buffers, help, etc.
return {
  "ibhagwan/fzf-lua",
  cmd = "FzfLua",
  keys = {
    { "<leader>ff", function() require("fzf-lua").files() end, desc = "Find files" },
    { "<leader>fg", function() require("fzf-lua").live_grep() end, desc = "Grep in project" },
    { "<leader>fw", function() require("fzf-lua").grep_cword() end, desc = "Grep word under cursor" },
    { "<leader>fb", function() require("fzf-lua").buffers() end, desc = "Open buffers" },
    { "<leader>fo", function() require("fzf-lua").oldfiles() end, desc = "Recent files" },
    { "<leader>fh", function() require("fzf-lua").helptags() end, desc = "Help tags" },
    { "<leader>fk", function() require("fzf-lua").keymaps() end, desc = "Keymaps" },
    { "<leader>fd", function() require("fzf-lua").diagnostics_document() end, desc = "File diagnostics" },
    { "<leader>f/", function() require("fzf-lua").blines() end, desc = "Search in file" },
  },
  opts = {
    "fzf-native",
    fzf_colors = true, -- fzf takes its colors from Neovim's groups (colors/rex.lua)
    winopts = {
      height = 0.85,
      width = 0.85,
      preview = { layout = "vertical", vertical = "down:45%" },
    },
    files = {
      cmd = "fd --type f --hidden --follow --exclude .git",
    },
    grep = {
      rg_opts = "--column --line-number --no-heading --color=always "
        .. "--smart-case --hidden --glob '!.git/*'",
    },
  },
}
