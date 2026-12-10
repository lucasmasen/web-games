#!/bin/sh
# Double-click to play. Starts a small local server for the game (if one is not already running) and opens it.
cd "$(dirname "$0")" || exit 1
(sleep 1; open "http://localhost:8947/racing") &
python3 -m http.server 8947 >/dev/null 2>&1 || echo "The game server is already running. You can close this window."
