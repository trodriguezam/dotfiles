rex.action{
  name  = "copy_claude_session_id",
  title = "Copy Claude Session ID",
  run   = function(ctx, args)
    local p   = rex.block.call("com.superlogical.terminal", "process", {})
    local pid = p and p.foreground and p.foreground.pid

    local f = pid and io.open(os.getenv("HOME") .. "/.config/claude/sessions/" .. pid .. ".json")
    if not f then error("No Claude Code session found in this block.", 0) end
    local id = rex.json.decode(f:read("*a")).sessionId
    f:close()

    rex.exec({ "pbcopy" }, { stdin = id })
  end,
}

