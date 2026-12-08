#!/bin/sh
# Serve this folder on localhost and open it in the default browser. Ctrl+C stops it.
cd "$(dirname "$0")" || exit 1
# After exec, $$ is the server: if it failed to start (port busy), open nothing.
(sleep 1; kill -0 $$ 2>/dev/null && python3 -m webbrowser http://localhost:8899/) &
exec python3 -m http.server 8899 --bind 127.0.0.1
