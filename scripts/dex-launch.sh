#!/bin/sh
set -eu

# Android's native Desktop Mode renders more completely with these enabled.
# Harmless no-ops on devices/Android versions that don't recognize them.
adb shell settings put global enable_freeform_support 1 >/dev/null 2>&1 || true
adb shell settings put global force_desktop_mode_on_external_displays 1 >/dev/null 2>&1 || true

# Snapshot display IDs before creating the virtual display so we can identify the new one.
BEFORE_FILE=$(mktemp)
AFTER_FILE=$(mktemp)
trap 'rm -f "$BEFORE_FILE" "$AFTER_FILE"' EXIT

adb shell dumpsys display | grep -o 'mDisplayId=[0-9]*' | cut -d= -f2 | sort -u > "$BEFORE_FILE"

# Launch scrcpy in the background so we can send a HOME intent to the new display.
# Using --start-app would open Taskbar's settings UI instead of its desktop launcher.
scrcpy --new-display=1920x1080/284 &
SCRCPY_PID=$!

# Poll until the virtual display appears in Android's display list (up to 5 seconds).
NEW_DISPLAY=""
i=0
while [ $i -lt 10 ] && [ -z "$NEW_DISPLAY" ]; do
    sleep 0.5
    adb shell dumpsys display | grep -o 'mDisplayId=[0-9]*' | cut -d= -f2 | sort -u > "$AFTER_FILE"
    NEW_DISPLAY=$(comm -13 "$BEFORE_FILE" "$AFTER_FILE" | grep -v '^0$' | head -1) || true
    i=$((i + 1))
done

if [ -n "$NEW_DISPLAY" ]; then
    # Send HOME to the virtual display so Taskbar launches its desktop UI on it.
    adb shell am start \
        --display "$NEW_DISPLAY" \
        -a android.intent.action.MAIN \
        -c android.intent.category.HOME \
        -n com.farmerbb.taskbar/.activity.HSLActivity \
        >/dev/null 2>&1 || true
fi

wait $SCRCPY_PID

