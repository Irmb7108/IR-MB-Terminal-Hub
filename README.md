<div align="center">

<img src="package/contents/images/terminal-hub.svg" width="110" alt="IR-MB Terminal Hub">

# IR-MB // TERMINAL HUB

### Six terminals. One widget.

A lightweight, cyberpunk-inspired terminal launcher for KDE Plasma 6.

[![KDE Plasma](https://img.shields.io/badge/KDE_Plasma-6-1D99F3?style=for-the-badge&logo=kde&logoColor=white)](https://kde.org/plasma-desktop/)
[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)](https://archlinux.org/)
![QML](https://img.shields.io/badge/QML-41CD52?style=for-the-badge&logo=qt&logoColor=white)
![Version](https://img.shields.io/badge/Version-1.1.0-FF3344?style=for-the-badge)
[![License](https://img.shields.io/badge/License-GPL_3.0_or_later-25D8DF?style=for-the-badge)](LICENSE)

**English** | [فارسی](README.fa.md)

[Download](https://github.com/Irmb7108/IR-MB-Terminal-Hub/releases/latest) •
[Report an Issue](https://github.com/Irmb7108/IR-MB-Terminal-Hub/issues) •
[Changelog](CHANGELOG.md)

</div>

---

## Overview

IR-MB Terminal Hub is a custom KDE Plasma 6 widget designed to keep
your desktop panel clean while providing quick access to your
favorite terminal emulators.

Instead of pinning multiple terminal applications to your task
manager, access them from a single, compact popup menu.

Built with QML and designed around a dark carbon, cyan and crimson
color palette.

Part of the **IR-MB // RED PROTOCOL** desktop collection.

## Preview

<div align="center">

<img src="screenshots/preview.png" width="400" alt="Terminal Hub popup">

</div>

### Desktop Integration

![Desktop Preview](screenshots/desktop.png)

## Features

- Compact terminal launcher
- Six predefined terminal shortcuts
- Custom SVG panel icon
- Dark cyberpunk-inspired interface
- Smooth hover animations
- Individual terminal icons
- Middle-click shortcut for Alacritty
- Automatic popup dismissal after selecting a terminal
- No separate background daemon
- Local installation without root privileges
- Plasma 6 integration

## Supported Terminals

| Terminal | Executable | Included |
|----------|------------|----------|
| Alacritty | `/usr/bin/alacritty` | Yes |
| Ghostty | `/usr/bin/ghostty` | Yes |
| Kitty | `/usr/bin/kitty` | Yes |
| WezTerm | `/usr/bin/wezterm` | Yes |
| Konsole | `/usr/bin/konsole` | Yes |
| Foot | `/usr/bin/foot` | Yes |

> Terminal applications are not bundled with the widget.
> Install the applications you want to use separately.

## Controls

| Action | Function |
|--------|----------|
| Left Click | Toggle the terminal menu |
| Middle Click | Launch Alacritty |
| Click a terminal | Launch the selected terminal |
| Hover | Highlight the selected entry |

## Requirements

- KDE Plasma 6
- Qt 6 and Kirigami
- Plasma5Support executable data engine
- A working systemd user session
- `systemd-run`
- `kpackagetool6` for command-line installation

### Development Environment

| Component | Details |
|-----------|---------|
| Distribution | Arch Linux |
| Desktop | KDE Plasma 6.8.4 |
| Display Server | Wayland |
| Language | QML |
| Author | IR-MB |

Other distributions and Plasma versions have not been independently
verified.

## Installation

### Method 1 — Download a Release

Download the latest `.plasmoid` package from the
[Releases](https://github.com/Irmb7108/IR-MB-Terminal-Hub/releases)
page.

Install it with:

```bash
kpackagetool6 --type Plasma/Applet --install ./IR-MB-Terminal-Hub-v1.1.0.plasmoid
```

Alternatively, use Plasma's local widget installation dialog.

### Method 2 — Install from Source

```bash
git clone https://github.com/Irmb7108/IR-MB-Terminal-Hub.git

cd IR-MB-Terminal-Hub

bash install.sh
```

The installer checks for supported terminal executables and offers
to back up an existing widget installation before upgrading.

Do not run the installer as root.

### Method 3 — Manual Installation

From the repository root:

```bash
kpackagetool6 --type Plasma/Applet --install ./package
```

## Adding the Widget

1. Right-click your Plasma panel.
2. Enter Edit Mode.
3. Select Add Widgets.
4. Search for `IR-MB Terminal Hub`.
5. Drag the widget onto your panel.
6. Exit Edit Mode.

The installer does not automatically modify your panel layout.

## Updating

From a clean source checkout:

```bash
git pull --ff-only

bash install.sh
```

Alternatively, upgrade a downloaded package:

```bash
kpackagetool6 --type Plasma/Applet --upgrade ./IR-MB-Terminal-Hub-v1.1.0.plasmoid
```

If Plasma continues using an older version, logging out and back
in may be necessary.

## Uninstallation

Remove the widget from your panel first.

```bash
bash uninstall.sh
```

Or:

```bash
kpackagetool6 --type Plasma/Applet --remove org.irmb.terminalhub
```

Uninstalling the widget does not remove your terminal applications.

## Building a Release

Python 3 is required to build the distributable package.

```bash
bash build.sh
```

Generated files:

```text
dist/
├── IR-MB-Terminal-Hub-v1.1.0.plasmoid
└── IR-MB-Terminal-Hub-v1.1.0.plasmoid.sha256
```

Verify the package checksum:

```bash
cd dist

sha256sum -c IR-MB-Terminal-Hub-v1.1.0.plasmoid.sha256
```

## Design

The widget follows the IR-MB RED PROTOCOL visual identity.

| Element | Color |
|---------|-------|
| Background | `#060F16` |
| Surface | `#0B1920` |
| Hover | `#123039` |
| Cyan | `#25D8DF` |
| Crimson | `#FF3344` |
| Green | `#39E6A1` |
| Foreground | `#DCE6EA` |

## Project Structure

```text
IR-MB-Terminal-Hub/
├── package/
│   ├── metadata.json
│   └── contents/
│       ├── images/
│       │   └── terminal-hub.svg
│       └── ui/
│           └── main.qml
├── screenshots/
│   ├── desktop.png
│   └── preview.png
├── install.sh
├── uninstall.sh
├── build.sh
├── CHANGELOG.md
├── LICENSE
├── README.md
└── README.fa.md
```

## Known Limitations

- Terminal executable paths are currently predefined.
- Missing terminals remain visible in the popup.
- Alacritty is currently the fixed middle-click shortcut.
- The launcher requires a working systemd user session.
- Custom terminal entries are not yet configurable through the GUI.

## Roadmap

- [x] Plasma 6 widget
- [x] Custom SVG icon
- [x] Animated terminal menu
- [x] Middle-click launcher
- [x] Release package builder
- [ ] Automatic terminal detection
- [ ] Configurable terminal list
- [ ] Default terminal selection
- [ ] Custom accent colors
- [ ] Terminal context menus
- [ ] Plasma configuration page
- [ ] KDE Store publication

## Related Projects

- [My Dotfiles](https://github.com/Irmb7108/dotfiles)
- [My Neovim Configuration](https://github.com/Irmb7108/nvim)

## Contributing

Issues, suggestions and pull requests are welcome.

When reporting a problem, please include your distribution,
Plasma version and a description of the issue.

Remove private information from logs before sharing them.

## License

This project is licensed under the
GNU General Public License v3.0 or later.

See [LICENSE](LICENSE) for details.

The desktop wallpaper and third-party application icons visible
in screenshots are not distributed as part of the widget package.

---

<div align="center">

### IR-MB // RED PROTOCOL

**Built for Linux. Designed for freedom.**

[GitHub](https://github.com/Irmb7108) •
[Dotfiles](https://github.com/Irmb7108/dotfiles)

`Hello, friend.`

</div>
