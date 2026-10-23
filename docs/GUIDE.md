# Retro Multi Installer - Didactic Guide

## Overview
Retro Multi Installer is a Bash-based installer for retro computing emulators, tools and system helpers on Debian/Ubuntu family distributions.

## Main entry point
Run:
```bash
./retroinstaller.sh
```
`retroinstaller.sh` checks that `dialog` is installed and then calls `commonscripts/menugen.sh` to display menus.

## Directory layout
- `menus/`: text files defining each menu.
- `installers/`: one script per installable software, named `<key>_installer.sh`.
- `commonscripts/`: shared helper scripts.
- `shotcuts/`: desktop entries, menus and icons copied when software is installed.
- `txtinfo/`: success messages shown after installation.
- `resources/`: icons and images used by the README.

## Menu files
Each line has three fields separated by spaces (the description uses non-breaking spaces):
```
arch key Description
```
- `arch`: `all`, `x86`, `x86_64`, `menu`, etc.
- `key`: installer key or submenu name.
- `Description`: text shown in dialog.

`menugen.sh` filters lines by the current architecture and displays them with `dialog`.

## Installing software
When a non-menu key is selected, `retroinstaller.sh` creates `tmp/`, runs `installers/<key>_installer.sh`, then `commonscripts/infogen.sh` shows the result using `txtinfo/<key>.txt` or an error file.

## Common scripts
- `instalator.sh`: installs APT packages.
- `gitinstaller.sh`: clones or updates a Git repository.
- `appimageinstaller.sh`: downloads and installs an AppImage.
- `makeopenchangetodir.sh`: creates and enters a directory.
- `createshortcuts.sh`: installs desktop shortcuts.
- `infogen.sh`: shows success/error dialogs.
- `githubversion.sh` / `sourceforgeversion.sh`: detect latest versions.

## Adding a new installer
1. Create `installers/<key>_installer.sh`.
2. Make it executable.
3. Add a line to the relevant menu file.
4. Optionally add `txtinfo/<key>.txt`.
5. Optionally add shortcut files under `shotcuts/`.

## Update menu
The update menu contains system and helper installers, including:
- autoinstall, compress, dvd, GParted, fonts, multiinstall, synaptic, debsums, flatpak, snap, updateos, updateown and readme.

## Fonts
The fonts submenu installs Microsoft Core Fonts and Fira OpenType.

## Package managers
- `debsums_installer.sh` installs debsums to verify installed package files.
- `flatpak_installer.sh` installs Flatpak and adds the Flathub remote.
- `snap_installer.sh` installs snapd when needed. Canonical distributions usually include snap by default.

## Release
Release files are provided as ZIP and DEB. The ZIP contains the whole installer tree. The DEB installs it under `/opt/retromultiinstaller` and creates a launcher.
