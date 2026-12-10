-- General mappings.
local map = vim.keymap.set

map("n", "<Esc>", ":nohlsearch<CR>", { desc = "Clear search highlight" })

-- Insert mode: alt
map("i", "<M-BS>", "<C-w>", { desc = "Delete word before cursor" })
map("i", "<M-b>", "<C-Left>", { desc = "Word back" })
map("i", "<M-f>", "<C-Right>", { desc = "Word forward" })
map("i", "<C-a>", "<Home>", { desc = "Line start" })
map("i", "<C-e>", "<End>", { desc = "Line end" })

-- Splits
map("n", "<C-h>", "<C-w>h", { desc = "Go to left split" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower split" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper split" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right split" })

-- Move by screen line on wrapped lines, by real line with a count
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Down (screen line)" })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Up (screen line)" })
map("v", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Down (screen line)" })
map("v", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Up (screen line)" })

-- Move selection
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep the cursor centered
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv", { desc = "Next match, centered" })
map("n", "N", "Nzzzv", { desc = "Previous match, centered" })

-- Clipboard and registers
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank line to clipboard" })
map("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting the register" })
map("n", "<leader>fr", ":registers<CR>", { desc = "Open registers" })

-- Diagnostics
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics to loclist" })

-- a" / a' / a`: include the quotes but not the surrounding white space (like 2i").
-- Maps "a" alone and reads the next key itself: an `a"` mapping would time out
-- (timeoutlen) while typing the shifted quote and fall back to the built-in a".
local quotes = { ['"'] = true, ["'"] = true, ["`"] = true }
map({ "o", "x" }, "a", function()
	local c = vim.fn.getcharstr()
	return (quotes[c] and "2i" or "a") .. c
end, { expr = true, desc = "Around (quotes without white space)" })
