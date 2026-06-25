#!/bin/sh
set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
APPDIR="/usr/local/share/applications"

# Drop scrcpy's own generic launchers (installed by `ninja install`); we ship
# branded replacements below.
sudo rm -f "$APPDIR/scrcpy.desktop" "$APPDIR/scrcpy-console.desktop"

sudo install -Dm644 "$REPO_ROOT/data/applications/deskcpy-mirror.desktop" \
    "$APPDIR/deskcpy-mirror.desktop"
sudo install -Dm644 "$REPO_ROOT/data/applications/deskcpy-dex.desktop" \
    "$APPDIR/deskcpy-dex.desktop"

echo "install-launchers: installed deskcpy-mirror.desktop and deskcpy-dex.desktop to $APPDIR"
