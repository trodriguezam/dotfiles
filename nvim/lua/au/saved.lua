-- Clears 'modified' when the text matches the saved file again. Undo and redo
-- already do it; this covers new edits that restore the text (dd then P, etc.).
-- The size check is constant time, so the hash only runs when sizes match.
local group = vim.api.nvim_create_augroup("saved_state", { clear = true })

local function size(buf)
	return vim.api.nvim_buf_get_offset(buf, vim.api.nvim_buf_line_count(buf))
end

local function hash(buf)
	return vim.fn.sha256(table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), "\n"))
end

local function tracked(buf)
	return vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= ""
end

vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "FileChangedShellPost" }, {
	group = group,
	callback = function(ev)
		if not tracked(ev.buf) then
			return
		end
		vim.b[ev.buf].saved = { size = size(ev.buf), hash = hash(ev.buf) }
	end,
})

vim.api.nvim_create_autocmd("TextChanged", {
	group = group,
	callback = function(ev)
		local saved = vim.b[ev.buf].saved
		if not saved or not vim.bo[ev.buf].modified or size(ev.buf) ~= saved.size then
			return
		end
		if hash(ev.buf) == saved.hash then
			vim.bo[ev.buf].modified = false
		end
	end,
})
