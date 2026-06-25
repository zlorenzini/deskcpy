# deskcpy

Mirror and desktop-mode your Android phone on Linux — no manual build steps,
no SDL3 version hunting, no Android SDK download.

This project bundles [scrcpy](https://github.com/Genymobile/scrcpy)
(Apache-2.0, by Genymobile and contributors) and adds two ready-to-use
launchers:

- **Phone Mirror** — plain screen mirroring and control over USB or wireless ADB.
- **Phone Desktop Mode** — opens your phone's native Android Desktop Mode
  (Android 16+) in a resizable window, using scrcpy's virtual display
  support. This works on any phone running Android 16 or later — it's a
  stock Android feature, not tied to any particular manufacturer.

Unlike a `.deb`-based install, `deskcpy` builds scrcpy (and SDL3, if your
distro doesn't package it) from source, so it works across Debian-based
Linux distros and architectures rather than just one.

## Requirements

- A Debian-based Linux distro (Debian, Ubuntu, Raspberry Pi OS, JetPack/Jetson
  Linux, etc.), arm64 or x86_64
- `sudo` access (for installing system packages and `ninja install`)
- An Android phone with USB debugging enabled (Settings → About phone →
  tap Build number 7 times → Developer options → USB debugging)
- For Phone Desktop Mode specifically: Android 16 or later on the phone

## Install

```sh
git clone --recurse-submodules https://github.com/zlorenzini/deskcpy
cd deskcpy
./install.sh
```

`install.sh` is idempotent: it checks for system packages, a usable SDL3
(via `pkg-config`), and an already-built scrcpy before doing any work, so
re-running it after a partial install or distro upgrade is safe.

## Usage

1. Plug in your phone via USB (or set up wireless ADB) and accept the
   "Allow USB debugging" prompt on the phone.
2. Open **Phone Mirror** or **Phone Desktop Mode** from your applications
   menu, or run `scrcpy` / `scrcpy --new-display=1920x1080/284` directly.

## Credits

This project exists to save people the trouble of hunting down a
distro-packaged SDL3 and building [scrcpy](https://github.com/Genymobile/scrcpy)
from source by hand. All the actual mirroring/desktop-mode functionality is
scrcpy's — go star their repo.
