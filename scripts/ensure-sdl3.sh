#!/bin/sh
set -eu

SDL_MIN_VERSION="3.2.0"
SDL_TAG="release-3.2.30"

if pkg-config --exists sdl3 && pkg-config --atleast-version="$SDL_MIN_VERSION" sdl3; then
    echo "ensure-sdl3: system SDL3 $(pkg-config --modversion sdl3) satisfies >= $SDL_MIN_VERSION, skipping build"
    exit 0
fi

echo "ensure-sdl3: no usable SDL3 found via pkg-config, building $SDL_TAG from source"

WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT

git clone --depth 1 --branch "$SDL_TAG" https://github.com/libsdl-org/SDL "$WORKDIR/SDL"
cmake -S "$WORKDIR/SDL" -B "$WORKDIR/SDL/build" -DCMAKE_BUILD_TYPE=Release
cmake --build "$WORKDIR/SDL/build" --parallel "$(nproc)"
sudo cmake --install "$WORKDIR/SDL/build"
sudo ldconfig

echo "ensure-sdl3: installed SDL3 $(pkg-config --modversion sdl3)"
