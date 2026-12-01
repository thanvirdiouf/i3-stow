# Dotfiles

<!-- SPDX-License-Identifier: GPL-3.0-or-later -->

My Linux/X11 desktop, with i3 and bspwm sessions, managed with GNU Stow.

![i3 desktop with the full-width Quickshell bar and a translucent Kitty terminal](docs/screenshots/desktop.png)

## Quickshell

The i3/bspwm bar stays visible across the full width of each screen. It sits
flush against the top and side edges, with a borderless Dracula background
and JetBrains Mono Nerd Font. It shows ten workspace buttons, the focused window
title, date/time, live PipeWire audio, battery, brightness, and a system tray.
The bar shows live CPU and RAM percentages. Hover for per-core usage and temperature,
or click to open the full monitor. The monitor shows CPU, GPU/VRAM, RAM, disk, network, hardware
temperatures, and process statistics. The application button opens the existing
Rofi launcher.

![Quickshell bar showing workspaces, the focused window, clock, CPU, and RAM](docs/screenshots/quickshell.png)

Run with `nixGL quickshell`. See the [Quickshell setup notes](docs/setup.md#quickshell)
for dependencies, the legacy tray bridge, and switching back to Polybar.

## Workspace switcher

In bspwm, hold **Super** and press **Tab** to browse occupied workspaces plus the
current one, ordered by recent use. Press Tab again to advance, add Shift to
reverse, release Super to switch, or press Escape to cancel. The cards show app
names, monitor names, and a miniature layout.

![Quickshell workspace switcher with rounded Dracula cards and purple selection](docs/screenshots/quickshell-workspaces.png)

**Super+wheel** works independently: up selects the previous occupied workspace
on the current monitor, down selects the next, and both directions wrap.

## System monitor

![CPU, GPU and VRAM, memory, temperatures, disk, network, and processes](docs/screenshots/quickshell-monitor.png)

## Wallpaper switcher

Put your images in `~/.config/wallpapers/` and press **Super+Shift+W** to browse
their thumbnails. Type to filter, press Enter to apply, or Escape to cancel.
The picker creates the folder with the bundled wallpaper if needed. i3 and bspwm
restore your last selection when they start.

![Rofi wallpaper picker with a search field and image thumbnails](docs/screenshots/wallpaper-switcher.png)

## Rofi launcher and power menu

| Application launcher | Power menu |
| --- | --- |
| <img src="docs/screenshots/rofi-launcher.png" alt="Rofi application launcher with Dracula colors" width="400"> | <img src="docs/screenshots/rofi-power-menu.png" alt="Rofi power menu with Dracula colors" width="400"> |

## Polybar fallback

Workspaces, window title, clock, volume, battery, brightness, and system tray.

![Polybar close-up showing workspace buttons, clock, audio, battery, brightness, and tray](docs/screenshots/polybar.png)

<details>
<summary>Dwindle tiling preview</summary>

![Three kitty windows arranged by i3's dwindle autotiling](docs/screenshots/tiling.png)

</details>

<details>
<summary>Animated lockscreen preview</summary>

![Superman shield mapped onto the spinning purple lock ball; shader render preview](docs/screenshots/lockscreen-superman.png)

| Idle ball | While typing a password |
| --- | --- |
| ![Superman shield on the rotating purple ball](docs/screenshots/lockscreen-superman-detail.png) | ![Superman ball remains visible inside i3lock's typing ring](docs/screenshots/lockscreen-superman-typing.png) |

The ball keeps spinning inside the native typing ring. These shader previews
show the idle and simulated typing states.

</details>

## What's included

- **i3:** dwindle autotiling, gaps, and rounded purple borders.
- **bspwm + sxhkd:** an alternative session with native longest-side tiling and the same applications, shortcuts, Quickshell bar, and lockscreen. See the [bspwm guide](docs/bspwm.md).
- **Picom + kitty:** animated tile resizing with upstream Picom 13, blur, shadows, and Catppuccin Mocha terminal colors.
- **Lockscreen:** a Superman shield on a spinning purple ball animated by Picom, with native i3lock authentication.
- **LightDM:** the GTK login screen uses the bundled wallpaper, rounded Dracula panels, and JetBrains Mono. See the [LightDM guide](docs/lightdm.md).
- **Rofi:** default application launcher and a power menu with confirmation prompts.
- **Polybar:** a fallback bar with audio and brightness controls.
- **Quickshell:** a full-width top bar and live resource monitor sharing the desktop's Dracula palette.

Neovim/LazyVim, Bash, mpv, and desktop-portal settings are also included.

## Setup

```sh
git clone https://github.com/thanvirdiouf/i3-stow.git "$HOME/.dotfiles"
cd "$HOME/.dotfiles"
```

Follow the [setup guide](docs/setup.md) for dependencies, Stow commands, and
machine-specific adjustments. Stow links configurations; it does not install apps.

## Essential shortcuts

| Shortcut | Action |
| --- | --- |
| `Super+Enter` | Open kitty |
| `Super+A` / `Super+Backspace` | Rofi launcher / power menu |
| `Super+Shift+W` | Choose a wallpaper in i3 or bspwm |
| `Super+F12` | Quickshell system monitor |
| `Super+1`–`0` | Switch workspace |
| `Super+Shift+D` | Toggle dwindle autotiling |
| `Super+L` | Lock the screen |
| `Print` / `Shift+Print` | Full-desktop / area screenshot |
| `Super+Shift+C` | Reload i3 |

More bindings are in the [i3 config](.config/i3/config). The [bspwm guide](docs/bspwm.md)
explains its equivalent controls and native layout choices.

## License

[![GNU GPLv3](https://www.gnu.org/graphics/gplv3-127x51.png)](COPYING.md)

Original code, configuration, and documentation: **GPL-3.0-or-later**
([COPYING.md](COPYING.md)). Bundled third-party files retain their own licenses.
