-- nvim-treesitter (main branch): parsers, highlighting and indentation.
-- The main branch has no ensure_installed/highlight: parsers are installed here
-- and tree-sitter is started on each FileType.
return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")
    local ts_config = require("nvim-treesitter.config")
    ts.setup()

    local parsers = {
      "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
      "python", "javascript", "typescript", "tsx", "html", "css",
      "json", "yaml", "toml", "bash", "gitcommit", "diff",
    }
    local installed = ts_config.get_installed("parsers")
    local missing = vim.tbl_filter(function(p)
      return not vim.tbl_contains(installed, p)
    end, parsers)
    if #missing > 0 then ts.install(missing) end

    local function start(buf, lang)
      if not pcall(vim.treesitter.start, buf, lang) then return end
      if vim.treesitter.query.get(lang, "indents") then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end

    vim.api.nvim_create_autocmd("FileType", {
      desc = "Start tree-sitter, installing the parser if missing",
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then return end

        if vim.tbl_contains(ts_config.get_installed("parsers"), lang) then
          start(args.buf, lang)
        elseif vim.tbl_contains(ts_config.get_available(), lang) then
          ts.install(lang):await(function()
            if vim.api.nvim_buf_is_valid(args.buf) then start(args.buf, lang) end
          end)
        end
      end,
    })
  end,
}
