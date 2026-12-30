# mango-dotfiles

[English](README.en.md) · [Bahasa Indonesia](README.md)

[![Void Linux](https://img.shields.io/badge/Void%20Linux-glibc-4786b3?logo=voidlinux&logoColor=white)](https://voidlinux.org/) [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A collection of **MangoWC + Waybar + Mako** desktop configs with a flat **orange** theme (synced from `orange.png`), plus a **rewrite variant for Umbriel v1** (Noctalia's compositor).

Clone it, run `install.sh`, and your desktop is ready. 🧡

Looking for Umbriel? Use the separate repo: [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles).

Maintained by [@rwetyu912-stack](https://github.com/rwetyu912-stack).

## Contents

```
config/
├── waybar/
│   ├── config.jsonc     # layout: user │ workspaces │ window … network │ notif │ kernel │ cpu │ ram │ clock
│   └── style.css        # flat, short centered │ separators, opacity 1
├── mako/config          # orange notification theme
├── mango/config.conf    # standalone MangoWC config: colors, input, blur, keybinds
└── systemd/user/
    ├── waybar.service
    ├── swaybg.service   # orange.png wallpaper
    └── mako.service
bin/                     # waybar-cpu, waybar-notif, shot, rec-toggle, etc.
extras/                  # fish config + maintenance scripts (optional)
docs/                    # SYSTEM.md + PACKAGES.md
wallpaper/orange.png
install.sh
```

## Documentation

- [`docs/SYSTEM.en.md`](docs/SYSTEM.en.md) — machine specs, package versions, services, config map, script list
- [`docs/PACKAGES.en.md`](docs/PACKAGES.en.md) — package checklist for a fresh Void Linux glibc install
- [`docs/TROUBLESHOOTING.en.md`](docs/TROUBLESHOOTING.en.md) — Mango won't render, Wayland session, missing deps
- [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles) — Umbriel v1 rewrite (separate repo)
- [`opencode-memory`](https://github.com/rwetyu912-stack/opencode-memory) — OpenCode memory + chat archive (`restore.sh`)

All MangoWC settings live in a single `config.conf` — no generated files, no extra tooling.

## Color palette (from `orange.png`)

| Role | Hex |
|---|---|
| Bar / notification background | `#2d120a` |
| Primary text (lightened orange) | `#f8d9b6` |
| Accent / user / workspaces | `#e8810c` |
| Workspace hover | `#692202` |
| Empty workspace | `#b98567` |
| Urgent / disconnected | `#eea049` |
| Separator | `#b64c03` |
| Right widgets — kernel | `#e8810c` |
| Right widgets — CPU | `#e37a0d` |
| Right widgets — RAM | `#d8670a` |
| Right widgets — clock | `#cb5902` |
| MangoWC border | `0xa07d68ff` |
| MangoWC focus | `0xe8810cff` |

## Install

```bash
git clone https://github.com/rwetyu912-stack/mango-dotfiles.git
cd mango-dotfiles
./install.sh
```

The script will:

- back up old configs to `~/.config-backup-<timestamp>/`
- refuses to run on non-Void distros (distro guard)
- copy all configs, scripts and user systemd units, replacing hardcoded paths with `$HOME` automatically
- copy wallpapers to `~/wallpaper/` + create `current.png` symlink
- `daemon-reload` + `enable --now` the `waybar`, `mako`, `swaybg`, `cliphist` services and timers

**Note:** run it from inside a Wayland/Mango session so `systemctl --user` is available.
On Void Linux the compositor package is **`mangowc`** (not `mangowm`): `sudo xbps-install -S mangowc`.

## Dependencies

- `mangowc`, `waybar`, `mako`, `swaybg`, `xorg-server-xwayland`
- `xbps-install -Svu` → see [`docs/PACKAGES.en.md`](docs/PACKAGES.en.md)
- Font: **JetBrainsMono Nerd Font**
- Screenshots: `grim` + `slurp`
- Helper scripts: `wf-recorder`, `wl-copy`, `librewolf`, `thunar`, `foot`, `makoctl`, `python3`

## Customizing on a new machine

- `config/mango/config.conf` — keybinds, colors, input/trackpad, favorite apps
- `config/waybar/config.jsonc` — bar modules and formats
- `config/waybar/style.css` — colors and separators
- `wallpaper/orange.png` — swap for another wallpaper, then update `config/systemd/user/swaybg.service`
- Screenshots (`Super+S`, etc.) are saved to `~/Pictures/Screenshots/` and auto-copied to the clipboard as `image/png` — just press `Ctrl+V`
- System theme is synced too: fuzzel (also used by rofimoji), foot, GTK3/4, Mako, and MangoWC borders share the same `orange.png` palette
- Change wallpaper + sync theme at once: `set-wallpaper ~/wallpaper/name.png` (Waybar, fuzzel, MangoWC, foot, mako, GTK, fish, swaylock, Papirus folders) — details in [`docs/THEME.en.md`](docs/THEME.en.md)
- Window borders are off (`border_px=0`) — no ring around programs
- `custom/host` widget (`user@host ~`, no `>`) shows on the left of Waybar, between workspaces and window, separated by `│`. Dynamic from `whoami` + `uname -n`.
- Workspaces show all `1 2 3 … 9` in a row (including empty ones, greyed out). Separator on the left of workspaces stays removed.
- Thunar folders (Papirus-Dark) are orange via `bin/papirus-orange` — no sudo, the theme is copied to `~/.local/share/icons/`
- Fuzzel hides `qv4l2`, `qvidcap`, `xgps`, `xgpsspeed`, `lstopo`, `Foot`, `Foot Client`, `Foot Server`, `Qt Assistant`, `Qt Widgets Designer`, `Qt Linguist`, and `Qt D-Bus Viewer` via `NoDisplay=true` overrides in `~/.local/share/applications/`
- Waybar details and polish philosophy: [`docs/WAYBAR.en.md`](docs/WAYBAR.en.md)

## Updating later

```bash
cd mango-dotfiles && git pull && ./install.sh
```
