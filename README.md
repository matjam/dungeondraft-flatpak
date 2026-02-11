# Dungeondraft Flatpak for Arch Linux

Dungeondraft tends to crash on Arch Linux (and derivatives like CachyOS, EndeavourOS, etc.) because the system libraries are too new for the bundled Godot 3.4.2 + Mono runtime. Packaging it as a Flatpak gives it a stable set of runtime libraries to link against.

## Prerequisites

- [Flatpak](https://flatpak.org/setup/) with the Flathub remote configured
- `flatpak-builder`

```bash
sudo pacman -S flatpak flatpak-builder
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install flathub org.freedesktop.Platform//24.08 org.freedesktop.Sdk//24.08
```

## Setup

1. Download the Linux build of Dungeondraft from [dungeondraft.net](https://dungeondraft.net/) and place the zip in this directory.

2. Build and install:

```bash
make
```

3. Run:

```bash
flatpak run com.dungeondraft.Dungeondraft
```

It should also appear in your desktop application launcher.

## Notes

- Maps and files are accessible under `~/Documents`.
- No audio support (Dungeondraft doesn't use audio).
- Runs under XWayland on Wayland sessions.
- Network access is not enabled. If you need online features (e.g., license activation), run Dungeondraft outside the Flatpak for that step, then use the Flatpak for regular use.

## Updating

When a new version of Dungeondraft is released, update the `ZIP` variable in the `Makefile` to match the new filename, place the new zip in this directory, and run `make` again.
