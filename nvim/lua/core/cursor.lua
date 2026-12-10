-- Helix-style cursor: a block in every mode, colored by mode.
--
-- The colors are palette indexes. Neovim asks Rex for their current RGB value
-- (OSC 4) and sets the cursor with it (OSC 12), so the cursor follows Rex's
-- theme without hex values here. Normal mode takes color 34,
-- not the theme's own cursor: in many themes that one is close to the insert
-- green. The statusline's mode block uses the same indexes, and the selection
-- a tint of the select color (colors/rex.lua).
--
-- Rex on Mac draws OSC 12 from the release after 0.1.0 (2200); the fix shipped
-- first on iOS (0.1.2-preview.2222). In blocks made by `rex run --wait`, Rex
-- answers OSC 4 with a fixed default palette (open Rex bug). New panes
-- sometimes get it too, for as long as the pane lives; the query on focus
-- below fixes the colors once Rex answers with the theme again.
local palette = { normal = 34, insert = 2, select = 3, replace = 1 }

local rgb = {} -- palette index -> "rgb:rrrr/gggg/bbbb", as Rex reports it

-- Every mode names the Cursor group: without one, Neovim resets the cursor
-- color on each mode change and undoes ours.
vim.o.guicursor = "n-v-c-sm-i-ci-ve:block-Cursor,r-cr-o:hor20-Cursor,t:block-blinkon500-blinkoff500-TermCursor"

local function osc(body) vim.api.nvim_ui_send("\27]" .. body .. "\27\\") end

local function kind(mode)
  local m = mode:sub(1, 1)
  if m == "i" then return "insert" end
  if m == "R" then return "replace" end
  if m == "v" or m == "V" or m == "\22" or m == "s" or m == "S" or m == "\19" then return "select" end
  if m == "t" then return nil end -- the terminal's own cursor (TermCursor)
  return "normal"
end

local function apply()
  local k = kind(vim.api.nvim_get_mode().mode)
  local color = k and rgb[palette[k]]
  osc(color and ("12;" .. color) or "112")
end

-- Asked again on focus too: switching Rex between light and dark changes the palette.
local function query()
  for _, index in pairs(palette) do osc("4;" .. index .. ";?") end
end

local group = vim.api.nvim_create_augroup("core.cursor", {})
local au = function(event, callback) vim.api.nvim_create_autocmd(event, { group = group, callback = callback }) end

au("TermResponse", function(ev)
  local seq = type(ev.data) == "table" and ev.data.sequence or ev.data
  local index, color = (seq or ""):match("^\27%]4;(%d+);(rgb:[%x/]+)")
  if index then
    rgb[tonumber(index)] = color
    apply()
  end
end)

au({ "UIEnter", "FocusGained", "VimResume" }, query)
au("ModeChanged", apply)
au({ "VimLeavePre", "VimSuspend" }, function() osc("112") end)

