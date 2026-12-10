local token = vim.env.OSC7577_TOKEN
vim.env.OSC7577_TOKEN = nil

vim.api.nvim_create_autocmd("BufEnter", {
	callback = function(ev)
		if not token or vim.bo[ev.buf].buftype ~= "" then
			return
		end

		local buf_name = vim.api.nvim_buf_get_name(0)
		local argv = buf_name == "" and { "nvim" } or { "nvim", buf_name }

		for i, arg in ipairs(argv) do
			argv[i] = vim.base64.encode(arg)
		end

		local body = ("pid=%d:time=%d:argv=%s"):format(vim.uv.os_getppid(), os.time(), table.concat(argv, ","))
		local mac = vim.fn.sha256(body .. ":" .. token)

		io.stderr:write("\27]7577;", body, ":mac=", mac, "\27\\")
	end,
})
