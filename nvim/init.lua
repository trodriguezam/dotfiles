-- Leader first: <leader> mappings resolve when they are defined.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keys")
require("core.lazy")
