# Checklist paket — Void Linux (glibc)

[English](PACKAGES.en.md) · [Bahasa Indonesia](PACKAGES.md)

Repo ini ditujukan untuk **Void Linux glibc** (`x86_64`), **bukan Arch Linux**.
Semua paket desktop tersedia di repo resmi Void — tidak ada AUR / `paru`.

## Persiapan repo

```bash
sudo xbps-install -Svu
```

Pastikan `/etc/xbps.d/` memakai repo glibc (`https://repo-default.voidlinux.org/current`),
bukan `/current/musl`. Cek:
```bash
xbps-query -Rs mangowc
```

## Inti desktop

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

> **Penting:** nama paket Mango di Void adalah **`mangowc`** (nama lama), bukan `mangowm`.
> `wpctl` berasal dari paket `wireplumber`. `wl-copy`/`wl-paste` dari `wl-clipboard`.
> `xorg-server-xwayland` dibutuhkan supaya app X11 (Thunar, Librewolf, dll) bisa jalan di Wayland.

## Opsional / sesuai script di `extras/` dan `bin/`

```bash
sudo xbps-install -S \
  matugen localsend cliphist \
  papirus-folders papirus-icon-theme \
  ufw reflector btop htop \
  librewolf xdg-desktop-portal xdg-desktop-portal-wlr \
  xdg-user-dirs flatpak
```

> `matugen` dipakai `bin/apply-matugen` untuk tema dinamis dari wallpaper.
> `cliphist` dipakai `bin/clip-show` + `cliphist.service`.

## Font

```bash
fc-cache -fv
fc-match "JetBrainsMono Nerd Font"
```

Output yang diharapkan: `JetBrainsMonoNerdFont-Regular.ttf`.

## Build paket yang belum ada di repo (xbps-src)

Kalau suatu paket belum tersedia di binary repo Void:

```bash
sudo xbps-install -S git base-devel
git clone https://github.com/void-linux/void-packages.git ~/void-packages
cd ~/void-packages
./xbps-src binary-bootstrap
./xbps-src pkg <nama-paket>
sudo xi <nama-paket>
```

## Umbriel v1 (varian rewrite)

Config Umbriel ada di repo terpisah: [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles).

## Verifikasi cepat

```bash
command -v mangowc waybar mako swaybg
xbps-query -Rs mangowc
systemctl --user status waybar.service mako.service swaybg.service
waybar --version
mako --version
swaybg --version
pgrep -a swaybg   # harus showing ~/wallpaper/current.png
```

Kalau Mango belum muncul setelah login, baca [`TROUBLESHOOTING.md`](TROUBLESHOOTING.md).
