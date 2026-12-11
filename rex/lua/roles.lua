-- Color roles shared by the programs that follow Rex's theme: what each color
-- is for, as a terminal palette index. Rex sets the colors; this file picks
-- the index for each role, so a role looks the same in every program.
--
-- Used by Neovim (nvim/colors/rex.lua) and Claude Code (claude/themes/rex.lua).
-- What a single program chooses for itself (Neovim's selection and mode
-- colors, Claude's orange) stays in that program's file.
--
-- Palette indexes:
--   0-15     the theme's ANSI colors
--   16, 231  the theme's background and text
--   232-255  a ramp from background to text
--   17-230   tints from the background toward an accent: 16 + k * step, with
--            k = 1, 2, 3 for 20, 40 and 60% and step red 36, green 6, blue 1,
--            yellow 42, magenta 37, cyan 7
--
-- 16-255 follow the theme only with "Use extended theme palette" on and
-- automatic generation; in light themes 232 must sit next to the background
-- ("Reverse palette" in Rex's theme sheet).

return {
  -- Defined by the theme
  background = 16,
  text = 231,
  dim = 8, -- comments, line numbers, borders, inactive text
  error = 1,
  success = 2,
  warning = 3,
  info = 4,
  hint = 6,

  -- Surfaces: steps on the ramp from background to text
  surface = {
    line = 233, -- current line, tab line
    panel = 234, -- floats, popups, side panels
    bar = 235, -- status bar
    raised = 236, -- selected item, user message
    code = 237, -- code blocks
  },

  -- Diffs: tints of green, red and yellow behind the text
  diff = {
    add = 28,
    delete = 88,
    change = 58,
    add_word = 34,
    delete_word = 124,
    change_word = 100,
    add_dim = 22,
    delete_dim = 52,
  },
}
