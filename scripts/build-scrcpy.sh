#!/bin/sh
set -eu

SCRCPY_VERSION="4.0"
SCRCPY_SERVER_TAG="v4.0"
SCRCPY_SERVER_SHA256="84924bd564a1eb6089c872c7521f968058977f91f5ff02514a8c74aff3210f3a"
SCRCPY_SERVER_URL="https://github.com/Genymobile/scrcpy/releases/download/${SCRCPY_SERVER_TAG}/scrcpy-server-${SCRCPY_SERVER_TAG}"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SCRCPY_SRC="$REPO_ROOT/vendor/scrcpy"
BUILD_DIR="$SCRCPY_SRC/build"

if command -v scrcpy >/dev/null 2>&1 && \
   scrcpy --version 2>&1 | head -1 | grep -q " ${SCRCPY_VERSION} "; then
    echo "build-scrcpy: scrcpy ${SCRCPY_VERSION} already installed, skipping build"
    exit 0
fi

WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT
SERVER_JAR="$WORKDIR/scrcpy-server-${SCRCPY_SERVER_TAG}"

echo "build-scrcpy: fetching prebuilt scrcpy-server ${SCRCPY_SERVER_TAG}"
wget -q -O "$SERVER_JAR" "$SCRCPY_SERVER_URL"
echo "${SCRCPY_SERVER_SHA256}  ${SERVER_JAR}" | sha256sum --check

if [ -d "$BUILD_DIR" ]; then
    meson setup --reconfigure "$BUILD_DIR" "$SCRCPY_SRC" \
        --prefix=/usr/local \
        -Dprebuilt_server="$SERVER_JAR" \
        -Dportable=false
else
    meson setup "$BUILD_DIR" "$SCRCPY_SRC" \
        --prefix=/usr/local \
        -Dprebuilt_server="$SERVER_JAR" \
        -Dportable=false
fi

ninja -C "$BUILD_DIR"
sudo ninja -C "$BUILD_DIR" install
sudo ldconfig

echo "build-scrcpy: installed $(scrcpy --version 2>&1 | head -1)"
