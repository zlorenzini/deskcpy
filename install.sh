#!/bin/sh
set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ ! -e "$SCRIPT_DIR/vendor/scrcpy/app/meson.build" ]; then
    echo "vendor/scrcpy submodule not initialized; run:" >&2
    echo "  git submodule update --init --recursive" >&2
    exit 1
fi

"$SCRIPT_DIR/scripts/install-system-deps.sh"
"$SCRIPT_DIR/scripts/ensure-sdl3.sh"
"$SCRIPT_DIR/scripts/build-scrcpy.sh"
"$SCRIPT_DIR/scripts/install-launchers.sh"

echo
echo "deskcpy installed. Look for \"Phone Mirror\" and \"Phone Desktop Mode\" in your"
echo "applications menu, or run 'scrcpy' directly."
