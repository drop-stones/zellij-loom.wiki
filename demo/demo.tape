# VHS tape for zellij-loom demo
#
# Usage:
#   cd /path/to/zellij-loom.wiki
#   vhs demo/demo.tape

Output demo/demo.gif

Set Shell "bash"
Set FontSize 14
Set Width 1200
Set Height 600
Set Theme "TokyoNight"
Set Padding 0

# Start zellij and grant permissions (hidden from recording)
Hide
Type "zellij --config demo/config.kdl --session loom-demo"
Enter
Sleep 4s
# Switch to normal mode and open loom to trigger permission dialog
Ctrl+g
Sleep 0.5s
Ctrl+f
Sleep 3s
# Grant permissions
Type "y"
Sleep 1s
# Close loom and return to locked
Escape
Sleep 0.5s
Escape
Sleep 1s
Show

# Open loom: Ctrl+g to normal, then Ctrl+f
Ctrl+g
Sleep 0.3s
Ctrl+f
Sleep 1.5s

# Type "zell" to fuzzy-filter zoxide dirs
Type "zell"
Sleep 1.5s

# Navigate to zellij-loom entry
Down
Down
Sleep 0.5s

# Open as new session
Enter
Sleep 2s

# Now in new session — open loom again to show 2 live sessions
Ctrl+g
Sleep 0.3s
Ctrl+f
Sleep 1.5s

# Show the 2-session list
Sleep 1s

# Switch back to loom-demo
Up
Up
Sleep 0.5s
Enter
Sleep 1s
