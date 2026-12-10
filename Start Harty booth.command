#!/bin/bash
# Double-click this file (in Finder) to open Harty's Maze for a booth:
#   - Chrome in kiosk mode: full screen, no tabs, no address bar, no bookmarks
#   - booth mode on: nothing saved, and it starts over by itself for each new visitor
#   - the Mac's screen stays awake for 12 hours
# To leave: press Cmd+Q (quits that Chrome window). The Terminal window can then be closed.
cd "$(dirname "$0")" || exit 1
PAGE="file://$(pwd)/harty-maze-builder.html?booth"
caffeinate -d -t 43200 &
CHROME="/Applications/Google Chrome.app"
if [ -d "$CHROME" ]; then
  # Its own profile, so it opens even if Chrome is already running, and nothing from your own browsing shows.
  open -na "$CHROME" --args --kiosk --no-first-run --no-default-browser-check --disable-pinch \
    --overscroll-history-navigation=0 --user-data-dir="$HOME/.harty-booth-chrome" "$PAGE"
else
  # No Chrome: Safari opens the page; press the "Full screen" button at the top of the page.
  open -a Safari "$PAGE"
fi
