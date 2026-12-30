# System profile

[English](SYSTEM.en.md) · [Bahasa Indonesia](SYSTEM.md)

> **Note:** this is an archive of the old **Arch Linux** reference machine where this repo was originally created.
> The repo now targets **Void Linux glibc** — for current setup see [`PACKAGES.en.md`](PACKAGES.en.md)
> and [`TROUBLESHOOTING.en.md`](TROUBLESHOOTING.en.md). Version numbers and package origins below no longer apply to Void.

## Machine

| Item | Value |
|---|---|
| OS | Arch Linux (rolling) |
| Kernel | `7.3.7-arch1-1` |
| CPU | Intel Xeon E3-1230 v2 @ 3.30GHz (4 cores / 8 threads) |
| GPU | AMD/ATI Oland XT (Radeon HD 8670 / R5 340X / R7 250–350) |
| Monitor | `DP-1`, 1366x768 |
| Session | Wayland, `XDG_CURRENT_DESKTOP=mango` |
| Hostname | `malas` |
| User | `topi` / `/home/topi` |
| Shell | Fish 4.9.3 |
| Timezone | `Asia/Jakarta` |
| Locale | `en_US.UTF-8` |
| Display manager | SDDM 0.21.0-7 |
| GPU driver | `amdgpu` (kernel) |
| Audio | PipeWire 1.6.12-1 + WirePlumber 0.5.19-1 |
| Memory | 7.7 GiB |
| Disk `/` | 465 GB (427 GB free at audit time) |

## Desktop software

| Package | Version |
|---|---|
| mangowm | 0.19.12-1 |
| waybar | 0.16.0-3 |
| mako | 1.11.0-1 |
| swaybg | 1.2.2-1 |
| swaylock | 1.8.6-1 |
| foot | 1.28.0-2 |
| fuzzel | 1.15.0-5 |
| thunar | 4.20.10-1 |
| wf-recorder | 0.6.0-2 |
| matugen | 4.2.0-1 |
| librewolf | 161.0.1_1-1 |
| fish | 4.9.3-1 |
| ttf-jetbrains-mono-nerd | 3.5.1-2 |
| sddm | 0.21.0-7 |

**Package origins:** 717 packages total — 195 from `core`, 510 from `extra`, 8 from `multilib`, 4 from AUR/manual (`paru-bin`, `localsend-bin`, `papirus-folders`, `pcsx2-latest-bin`). Every desktop package above comes from `extra`, including `librewolf`. Details in [`PACKAGES.md`](PACKAGES.md).

**Flatpak:** 1.18.6, remote `flathub` (system scope). One app: `org.vinegarhq.Sober` 1.8.0. Runtimes take ~4.1 GB in `/var/lib/flatpak`.

## Services

**User (enabled):** `waybar.service`, `mako.service`, `swaybg.service`, `wireplumber.service`, `pipewire.socket`, `pipewire-pulse.socket`, `xdg-user-dirs.service`, `p11-kit-server.socket`.

**System (enabled):** `NetworkManager.service`, `sddm.service`, `sshd.service`.

All desktop services in this repo are `enabled` — they start on every login, and no reboot is needed when only changing configs/CSS.

## Config map

| Repo file | System target |
|---|---|
| `config/waybar/config.jsonc` | `~/.config/waybar/config.jsonc` |
| `config/waybar/style.css` | `~/.config/waybar/style.css` |
| `config/mako/config` | `~/.config/mako/config` |
| `config/fuzzel/fuzzel.ini` | `~/.config/fuzzel/fuzzel.ini` (also used by rofimoji) |
| `config/foot/*` | `~/.config/foot/` |
| `config/gtk-3.0/*`, `config/gtk-4.0/*` | `~/.config/gtk-3.0/`, `~/.config/gtk-4.0/` |
| `config/mango/config.conf` | `~/.config/mango/config.conf` |
| `config/systemd/user/*.service` | `~/.config/systemd/user/` |
| `bin/*` | `~/.local/bin/` |
| `wallpaper/orange.png` | `~/wallpaper/orange.png` |

## Scripts in `bin/` (installed automatically)

| Script | Purpose |
|---|---|
| `waybar-cpu` | CPU percentage from `/proc/stat` |
| `waybar-notif` | Mako notification count (JSON via `makoctl`) |
| `waybar-window` | `app_id` of the focused window |
| `waybar-focus` | details of the focused window |
| `clip-show` | show clipboard content as a notification |
| `powermenu` | power menu via `fuzzel --dmenu` |
| `vol-osd` | volume control + animation-free OSD bar |
| `rec-toggle` | start/stop screen recording (`wf-recorder`) |
| `shot` | screenshots via `grim` / `slurp` + auto-copy to clipboard |
| `sddm-sync` | sync wallpaper + accent to the SDDM theme (needs sudo) |
| `setup-qylock` | install the `material-you-dark` SDDM theme (needs sudo) |
| `papirus-orange` | copy Papirus to user-local and set folder color to orange (no sudo) |

## `extras/` (optional, not installed automatically)

| File | Purpose |
|---|---|
| `fish/config.fish` | Fish abbreviations (`i`, `u`, `s`, `g`, `m`, ...), Yazi wrapper `y`, PATH |
| `bin/switch-network` | switch systemd-networkd → NetworkManager |
| `bin/peras-disk` | I/O and boot optimizations for HDD (needs sudo) |
| `bin/journal-cap` | cap journald size (needs sudo) |
| `bin/zram-max` | zram tuning (needs sudo + reboot) |
| `bin/rmbg` | remove image backgrounds via `rembg` |

Use extras manually:

```bash
cp extras/fish/config.fish ~/.config/fish/config.fish
cp extras/bin/* ~/.local/bin/ && chmod +x ~/.local/bin/*
```

## Notes

- The MangoWC config is standalone in a single `config/mango/config.conf` — no generated files.
- `shot` needs `grim` (+ `slurp` for `window`/`select` modes). Both are installed on this machine (`grim 1.5.0-2`, `slurp 1.5.0-2`) and tested.
- Paths in the repo use `/home/topi`; `install.sh` replaces them with `$HOME` automatically.
- Active wallpaper: `~/wallpaper/orange.png`, run by `swaybg -m fill`.
- Emoji picker: `Super + .` → `rofimoji --selector fuzzel --action copy --clipboarder wl-copy`.
