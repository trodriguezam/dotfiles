local o = vim.opt

-- Misc
o.showmode = false
o.backspace = "indent,eol,nostop"

-- Fold
o.foldmethod = "indent"
o.foldcolumn = "auto"
o.foldlevelstart = 99

-- Line numbers
o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.scrolloff = 8

-- Indentation
o.tabstop = 2
o.shiftwidth = 2
o.expandtab = true
o.smartindent = true

-- Long lines
o.linebreak = true
o.breakindent = true

-- Borders for floating windows and the popup menu.
o.winborder = "rounded"
o.pumborder = "rounded"

-- Search
o.ignorecase = true
o.smartcase = true
o.inccommand = "split"

-- Splits
o.splitright = true
o.splitbelow = true

-- Files
o.swapfile = false
o.undofile = true
o.confirm = true

-- Timing
o.updatetime = 250
o.timeoutlen = 400
