-- Rex configuration, mirroring ghostty/config keybinds.
-- Theme and font are set in Rex's Settings, not here.
-- Where a Ghostty bind collides with a Rex default, the Rex default is kept.

-- Prefix passthrough: ctrl+a twice sends ctrl+a to the program
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Tabs and windows
rex.bind("ctrl+a>t", "client.tab.new")
rex.bind("ctrl+a>n", "client.window.new")

-- Pane focus
rex.bind("ctrl+h", "pane.focus.left")
rex.bind("ctrl+j", "pane.focus.down")
rex.bind("ctrl+k", "pane.focus.up")
rex.bind("ctrl+l", "pane.focus.right")

-- Splits
rex.bind("ctrl+a>/", "pane.split.right")
rex.bind("ctrl+a>-", "pane.split.down")

-- Tab navigation
rex.bind("ctrl+a>shift+l", "client.tab.next")
rex.bind("ctrl+a>shift+h", "client.tab.previous")
rex.bind("ctrl+a>,", "client.tab.move.backward")
rex.bind("ctrl+a>.", "client.tab.move.forward")

for i = 1, 9 do
  rex.bind("ctrl+a>" .. i, "client.tab.goto", { index = i })
end

-- Pane layout
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>e", "pane.balance")
