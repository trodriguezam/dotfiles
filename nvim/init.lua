-- Leader first: <leader> mappings resolve when they are defined.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keys")
require("core.cursor")
require("core.lazy")
require("au.restore")
require("au.unfolds")
vim.cmd.colorscheme("rex")
