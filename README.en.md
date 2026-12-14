# mango-dotfiles

[English](README.en.md) · [Bahasa Indonesia](README.md)

[![Arch Linux](https://img.shields.io/badge/Arch%20Linux-rolling-1794d5?logo=archlinux&logoColor=white)](https://archlinux.org/) [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A collection of **MangoWC + Waybar + Mako** desktop configs with a flat **orange** theme (synced from `orange.png`), plus a **rewrite variant for Umbriel v1** (Noctalia's compositor).

Clone it, run `install.sh`, and your desktop is ready. 🧡

Looking for Umbriel? Use the separate repo: [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles).

Maintained by [@rwetyu912-stack](https://github.com/rwetyu912-stack).

## Contents

```
config/
├── mangobar/            # primary bar (lightweight, native MangoWC IPC)
│   ├── config.jsonc     # layout: workspaces │ host │ window … network │ notif │ kernel │ cpu │ ram │ clock
│   └── style.css        # flat, short centered │ separators, orange palette
├── waybar/              # fallback (old config, kept)
│   ├── config.jsonc
│   └── style.css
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
- [`docs/PACKAGES.en.md`](docs/PACKAGES.en.md) — package checklist for a fresh Arch install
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
- copy configs and scripts, replacing `/home/topi` with `$HOME` automatically
- copy the wallpaper to `~/wallpaper/orange.png`
- `daemon-reload` + `enable --now` the `waybar`, `mako`, and `swaybg` services

**Note:** run it from inside a Wayland/MangoWC session so `systemctl --user` is available.

## Dependencies

- `waybar`, `mako`, `swaybg`, `mangowc`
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
- Window borders are off (`border_px=0`) — no ring around programs
- Primary bar is **mangobar** (C, ~1 MiB, direct MangoWC IPC) — Waybar is only a fallback. `mangobar.service` is enabled; `waybar.service` is disabled to avoid a double bar.
- `custom/host` widget (`user@host ~`, no `>`) shows on the left of mangobar, between workspaces and window, separated by `│`. Dynamic from `whoami` + `uname -n`.
- Workspaces show all `1 2 3 … 9` in a row (including empty ones, greyed out). Separator on the left of workspaces stays removed.
- Thunar folders (Papirus-Dark) are orange via `bin/papirus-orange` — no sudo, the theme is copied to `~/.local/share/icons/`
- Fuzzel hides `qv4l2`, `qvidcap`, `xgps`, `xgpsspeed`, `lstopo`, `Foot`, `Foot Client`, and `Foot Server` via `NoDisplay=true` overrides in `~/.local/share/applications/`

## Updating later

```bash
cd mango-dotfiles && git pull && ./install.sh
```
