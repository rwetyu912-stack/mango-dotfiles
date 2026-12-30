# Package checklist — Void Linux (glibc)

[English](PACKAGES.en.md) · [Bahasa Indonesia](PACKAGES.md)

This repo targets **Void Linux glibc** (`x86_64`), **not Arch Linux**.
All desktop packages come from the official Void repositories — no AUR / `paru`.

## Prepare repositories

```bash
sudo xbps-install -Svu
```

Make sure `/etc/xbps.d/` uses the glibc repo (`https://repo-default.voidlinux.org/current`),
not `/current/musl`. Verify:
```bash
xbps-query -Rs mangowc
```

## Core desktop

```bash
sudo xbps-install -S \
  mangowc waybar mako swaybg swaylock \
  foot fuzzel thunar thunar-archive-plugin \
  wf-recorder grim slurp wl-clipboard \
  playerctl wireplumber pipewire pipewire-pulse \
  networkmanager sddm dbus elogind polkit \
  ttf-jetbrains-mono-nerd fish \
  micro python3 jq xorg-server-xwayland
```

> **Important:** the Mango package on Void is **`mangowc`** (old name), not `mangowm`.
> `wpctl` comes from `wireplumber`. `wl-copy`/`wl-paste` come from `wl-clipboard`.
> `xorg-server-xwayland` is needed so X11 apps (Thunar, Librewolf, etc.) work under Wayland.

## Optional / used by scripts in `extras/` and `bin/`

```bash
sudo xbps-install -S \
  matugen localsend cliphist \
  papirus-folders papirus-icon-theme \
  ufw reflector btop htop \
  librewolf xdg-desktop-portal xdg-desktop-portal-wlr \
  xdg-user-dirs flatpak
```

> `matugen` is used by `bin/apply-matugen` for dynamic wallpaper-based theming.
> `cliphist` is used by `bin/clip-show` + `cliphist.service`.

## Fonts

```bash
fc-cache -fv
fc-match "JetBrainsMono Nerd Font"
```

Expected output: `JetBrainsMonoNerdFont-Regular.ttf`.

## Building packages missing from the binary repo (xbps-src)

```bash
sudo xbps-install -S git base-devel
git clone https://github.com/void-linux/void-packages.git ~/void-packages
cd ~/void-packages
./xbps-src binary-bootstrap
./xbps-src pkg <package>
sudo xi <package>
```

## Umbriel v1 (rewrite variant)

Umbriel config lives in a separate repo: [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles).

## Quick verification

```bash
command -v mangowc waybar mako swaybg
xbps-query -Rs mangowc
systemctl --user status waybar.service mako.service swaybg.service
waybar --version
mako --version
swaybg --version
pgrep -a swaybg   # should show ~/wallpaper/current.png
```

If Mango still doesn't render after login, see [`TROUBLESHOOTING.md`](TROUBLESHOOTING.md).
