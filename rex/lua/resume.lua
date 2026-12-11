rex.set("resume.trust.lazygit", {
  command = { "lazygit" },
  detect = true,
})

rex.set("resume.trust.nvim", {
	command = { "nvim", rex.match.under("~") },
})

