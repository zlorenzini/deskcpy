#!/bin/sh
set -eu

# Android's native Desktop Mode renders more completely with these enabled.
# Harmless no-ops on devices/Android versions that don't recognize them.
adb shell settings put global enable_freeform_support 1 >/dev/null 2>&1 || true
adb shell settings put global force_desktop_mode_on_external_displays 1 >/dev/null 2>&1 || true

exec scrcpy --new-display=1920x1080/284
