#!/bin/bash
# Double-click this file (in Finder) to open Harty's Maze for a booth:
#   - Chrome in kiosk mode: full screen, no tabs, no address bar, no bookmarks
#   - booth mode on: nothing saved, and it starts over by itself for each new visitor
#   - the Mac's screen stays awake while the booth is open
# Starting it again restarts the booth: the old booth window closes first, so windows never pile up.
# This Terminal window closes itself once the booth is open.
# To leave: press Cmd+Q (quits the booth window).
cd "$(dirname "$0")" || exit 1
PAGE="file://$(pwd)/harty-maze-builder.html?booth"
PROFILE="$HOME/.harty-booth-chrome"
CHROME="/Applications/Google Chrome.app"
BOOTH="Google Chrome --kiosk .*--user-data-dir=$PROFILE"   # the booth's own Chrome (its helpers have no --kiosk)

# An older booth: quit it first, and the keep-awakes older versions of this file left running.
pkill -f "$BOOTH" 2>/dev/null
pkill -f "caffeinate -d -t 43200" 2>/dev/null
for _ in $(seq 1 40); do pgrep -f "$BOOTH" >/dev/null || break; sleep 0.25; done

if [ -d "$CHROME" ]; then
  # Its own profile, so it opens even if Chrome is already running, and nothing from your own browsing shows.
  open -na "$CHROME" --args --kiosk --no-first-run --no-default-browser-check --disable-pinch \
    --overscroll-history-navigation=0 --user-data-dir="$PROFILE" "$PAGE"
  # Keep the screen awake while the booth is open: this caffeinate ends by itself when the booth quits.
  for _ in $(seq 1 40); do BOOTH_PID=$(pgrep -f "$BOOTH" | head -1); [ -n "$BOOTH_PID" ] && break; sleep 0.25; done
  if [ -n "$BOOTH_PID" ]; then
    nohup caffeinate -d -w "$BOOTH_PID" >/dev/null 2>&1 &
  else
    nohup caffeinate -d -t 43200 >/dev/null 2>&1 &
  fi
else
  # No Chrome: Safari opens the page; use the browser's own full screen.
  open -a Safari "$PAGE"
  nohup caffeinate -d -t 43200 >/dev/null 2>&1 &
fi

# Close this Terminal window once the script has ended (a second later), and any finished window an
# older version of this file left behind. Only windows whose process has completed and that ran this file.
if [ "$TERM_PROGRAM" = "Apple_Terminal" ] && TTY=$(tty 2>/dev/null); then
  ( trap '' HUP; sleep 1; osascript - "$TTY" >/dev/null 2>&1 <<'APPLESCRIPT'
on run argv
  set myTTY to item 1 of argv
  tell application "Terminal"
    repeat with w in (get windows)
      try
        set t to selected tab of w
        if (tty of t is myTTY) or ((not busy of t) and (history of t contains "Start Harty booth") and (history of t contains "[Process completed]")) then close w
      end try
    end repeat
  end tell
end run
APPLESCRIPT
  ) &
fi
exit 0
