-- Migrated from tmux, Herdr and Ghostty.
-- Keys bound by both tmux and Herdr (ctrl+up, ctrl+down, ctrl+b>\, ctrl+b>-,
-- ctrl+b>shift+h/j/k/l, ctrl+b>r) are left unbound until you decide.
-- Splits use global cmd bindings instead of the ctrl+b prefix keys.

-- Let the focused terminal receive Cmd+Enter instead of opening a new tab.
-- Bare unbind (no action filter) clears whatever the defaults bind there.
rex.unbind("cmd+enter")

-- Splits: cmd/ctrl+\ side by side, cmd/ctrl+- stacked
rex.bind("cmd+\\", "pane.split", { direction = "right" })
rex.bind("cmd+-", "pane.split", { direction = "down" })
rex.bind("ctrl+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+-", "pane.split", { direction = "down" })

-- Prefix passthrough
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- tmux
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })

-- tmux repeatable bindings (bind -r)
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

-- Herdr
rex.bind("ctrl+left", "pane.focus", { direction = "left" })
rex.bind("ctrl+right", "pane.focus", { direction = "right" })
rex.bind("ctrl+b>shift+7", "client.tab.close")
rex.bind("f9", "client.sidebar.toggle")

-- Herdr resize mode
rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("ctrl+b>shift+r", "client.mode.enter", { name = "resize" })
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })
