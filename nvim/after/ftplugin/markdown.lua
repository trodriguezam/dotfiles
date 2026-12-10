local query =
	vim.treesitter.query.parse("markdown", "[(task_list_marker_unchecked) (task_list_marker_checked)] @marker")

local function toggle_checkboxes()
	local buf = vim.api.nvim_get_current_buf()
	local parser = vim.treesitter.get_parser(buf, "markdown", { error = false })
	if not parser then
		return
	end

	-- En normal, line("v") es la línea del cursor: el mismo código sirve para ambos modos.
	local s, e = vim.fn.line("v") - 1, vim.fn.line(".") - 1
	if s > e then
		s, e = e, s
	end

	local root = parser:parse()[1]:root()
	local markers, any_unchecked = {}, false
	for _, node in query:iter_captures(root, buf, s, e + 1) do
		local row, col = node:start()
		if row >= s and row <= e then
			if node:type() == "task_list_marker_unchecked" then
				any_unchecked = true
			end
			markers[#markers + 1] = { row, col }
		end
	end

	-- Se reemplaza solo el carácter de adentro de "[ ]" / "[x]"; el largo no cambia,
	-- así que las posiciones capturadas siguen siendo válidas.
	local mark = any_unchecked and "x" or " "
	for _, m in ipairs(markers) do
		vim.api.nvim_buf_set_text(buf, m[1], m[2] + 1, m[1], m[2] + 2, { mark })
	end

	if vim.fn.mode():match("^[vV\22]") then
		vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false)
	end
end

vim.keymap.set({ "n", "x" }, "<leader>x", toggle_checkboxes, { buffer = true, desc = "Toggle checkbox" })
