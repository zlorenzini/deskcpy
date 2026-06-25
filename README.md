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
  stock Android feature, not tied to any particular manufacturer. The
  launcher also enables `enable_freeform_support` and
  `force_desktop_mode_on_external_displays` (harmless no-ops on devices/
  versions that don't recognize them) for a more complete windowing
  experience.

### Optional: a real taskbar/app switcher

Android's native Desktop Mode has no built-in taskbar or app switcher beyond
Home/Back. [Taskbar](https://github.com/farmerbb/Taskbar) by farmerbb
(also on [F-Droid](https://f-droid.org/en/packages/com.farmerbb.taskbar/))
adds a PC-style taskbar, start menu, and app switching, and is built to work
with scrcpy's virtual displays. It's not bundled or auto-installed here,
because in practice it (and Android's desktop-mode-on-a-virtual-display
support in general) can get visually glitchy after extended use — e.g. the
clock widget encroaching on and eventually squeezing out the recent-apps
list, or the collapse arrow no longer visibly hiding the bar. This is an
upstream rough edge (see
[Genymobile/scrcpy#6638](https://github.com/Genymobile/scrcpy/issues/6638)),
not something `deskcpy` can fix. If you hit it, force-stopping and
reopening Taskbar, or restarting the scrcpy session, is the usual
workaround. Install it yourself via `adb install` or from F-Droid if you
want to try it.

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
