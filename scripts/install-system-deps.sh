#!/bin/sh
set -eu

PKGS="meson ninja-build pkg-config build-essential wget cmake git \
libusb-1.0-0-dev libavcodec-dev libavformat-dev libavdevice-dev \
libavutil-dev libswresample-dev adb"

MISSING=""
for pkg in $PKGS; do
    if ! dpkg -s "$pkg" >/dev/null 2>&1; then
        MISSING="$MISSING $pkg"
    fi
done

if [ -z "$MISSING" ]; then
    echo "install-system-deps: all system packages already present, skipping apt"
    exit 0
fi

echo "install-system-deps: installing:$MISSING"
sudo apt-get update
sudo apt-get install -y --no-install-recommends $MISSING
