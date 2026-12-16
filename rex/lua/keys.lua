--          <*> PANE <*>
-- split
rex.bind("alt+shift+cmd+h", "pane.split.left")
rex.bind("alt+shift+cmd+j", "pane.split.down")
rex.bind("alt+shift+cmd+k", "pane.split.up")
rex.bind("alt+shift+cmd+l", "pane.split.right")

rex.bind("alt+shift+cmd+left", "pane.split.left")
rex.bind("alt+shift+cmd+down", "pane.split.down")
rex.bind("alt+shift+cmd+up", "pane.split.up")
rex.bind("alt+shift+cmd+right", "pane.split.right")

-- focus
rex.bind("shift+cmd+h", "pane.focus.left")
rex.bind("shift+cmd+j", "pane.focus.down")
rex.bind("shift+cmd+k", "pane.focus.up")
rex.bind("shift+cmd+l", "pane.focus.right")

rex.bind("shift+cmd+left", "pane.focus.left")
rex.bind("shift+cmd+down", "pane.focus.down")
rex.bind("shift+cmd+up", "pane.focus.up")
rex.bind("shift+cmd+right", "pane.focus.right")

-- move
rex.bind("ctrl+alt+cmd+h", "pane.move.left")
rex.bind("ctrl+alt+cmd+j", "pane.move.down")
rex.bind("ctrl+alt+cmd+k", "pane.move.up")
rex.bind("ctrl+alt+cmd+l", "pane.move.right")

rex.bind("ctrl+alt+cmd+left", "pane.move.left")
rex.bind("ctrl+alt+cmd+down", "pane.move.down")
rex.bind("ctrl+alt+cmd+up", "pane.move.up")
rex.bind("ctrl+alt+cmd+right", "pane.move.right")

-- resize
rex.bind("ctrl+cmd+h", "pane.resize", { direction = "left" })
rex.bind("ctrl+cmd+j", "pane.resize", { direction = "down" })
rex.bind("ctrl+cmd+k", "pane.resize", { direction = "up" })
rex.bind("ctrl+cmd+l", "pane.resize", { direction = "right" })
rex.bind("ctrl+cmd+0", "pane.balance")

-- misc
rex.bind("shift+cmd+f", "pane.new_floating")
rex.bind("shift+ctrl+j", "client.prompt.next")
rex.bind("shift+ctrl+k", "client.prompt.previous")
rex.bind("shift+pageup", "client.scroll.page_up")
rex.bind("shift+pagedown", "client.scroll.page_down")

--          <*> TAB <*>
-- rename
rex.bind("shift+cmd+/", "client.tab.rename")

--          <*> SESSION <*>
-- rename
rex.bind("ctrl+cmd+/", "session.rename")
rex.bind("ctrl+alt+[", "session.collapse")
rex.bind("ctrl+alt+]", "session.expand")

-- navigation
rex.bind("ctrl+cmd+]", "session.next")
rex.bind("ctrl+cmd+[", "session.previous")

--          <*> VIEW <*>
-- config
rex.bind("shift+cmd+r", "client.config.reload")

--          <*> APP <*>
-- quick terminal
rex.bind("ctrl+alt+cmd+space", "client.quick_terminal.toggle")

--          <*> CUSTOM <*>
-- claude
rex.bind("ctrl+cmd+s", "copy_claude_session_id")

