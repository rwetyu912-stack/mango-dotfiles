# Package checklist

[English](PACKAGES.en.md) · [Bahasa Indonesia](PACKAGES.md)

Daftar paket yang terpasang di mesin referensi. Pakai ini kalau mau setup dari Arch bersih.

## Inti desktop

```bash
sudo pacman -S --needed \
  mangowm waybar mako swaybg swaylock \
  foot fuzzel thunar thunar-archive-plugin \
  wf-recorder grim slurp wl-clipboard \
  playerctl wireplumber pipewire pipewire-pulse \
  networkmanager sddm \
  ttf-jetbrains-mono-nerd fish \
  micro python jq
```

> `grim` dan `slurp` dipakai `bin/shot`. `wl-clipboard` (`wl-paste`/`wl-copy`) dipakai `clip-show` dan emoji picker. `wpctl` itu command dari `wireplumber`, bukan nama paket. Di Arch, paket Python bernama `python` (menyediakan `python3`).

## AUR / manual (via paru)

```bash
paru -S --needed \
  paru-bin localsend-bin \
  papirus-folders pcsx2-latest-bin
```

> `librewolf` **bukan** AUR — paketnya tersedia di repo official `extra`. `paru-bin` adalah paket AUR yang menyediakan command `paru`.

## Font

Pastikan font Nerd bisa dirender:

```bash
fc-cache -fv
fc-match "JetBrainsMono Nerd Font"
```

Output yang diharapkan: `JetBrainsMonoNerdFont-Regular.ttf`.

## Umbriel v1 (varian rewrite)

Config Umbriel ada di repo terpisah: [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles).

Sudah tersedia di repo official `extra` (audit: `umbriel 1.0.0-1`, `xdg-desktop-portal-umbriel 1.0.0-2`, `noctalia 5.7.0-1`):

```bash
sudo pacman -S --needed umbriel xdg-desktop-portal-umbriel noctalia
```

Waybar 0.16.0+ sudah menyediakan module `umbriel/workspaces` dan `umbriel/window` (tidak perlu patch).

## Opsional (sesuai script di `extras/`)

```bash
sudo pacman -S --needed \
  yazi rembg qt6-5compat   # yazi, rmbg, tema SDDM qylock
```

## Asal paket (hasil audit)

Total **717 paket**:

| Sumber | Jumlah | Keterangan |
|---|---|---|
| `core` | 195 | paket dasar sistem |
| `extra` | 510 | termasuk semua paket desktop di atas |
| `multilib` | 8 | library 32-bit (Steam, wine, dst) |
| AUR / manual | 4 | `paru-bin`, `localsend-bin`, `papirus-folders`, `pcsx2-latest-bin` |

Repo yang aktif di `/etc/pacman.conf`: `core`, `extra`, `multilib`. Orphan: tidak ada.

Cek asal paket:

```bash
pacman -Qn          # paket dari repo official
pacman -Qm          # paket asing (AUR / manual)
pacman -Sl          # daftar paket per repo
```

Contoh: `waybar`, `mako`, `mangowm`, `swaybg`, `foot`, `fuzzel`, `grim`, `slurp`, `matugen`, `librewolf`, `fish`, `ttf-jetbrains-mono-nerd` semuanya dari `extra`.

## Flatpak

Flatpak 1.18.6 terpasang, dengan satu remote:

| Remote | URL | Scope |
|---|---|---|
| `flathub` | `https://dl.flathub.org/repo/` | system |

Aplikasi Flatpak yang terpasang:

| App | Versi | Origin |
|---|---|---|
| `org.vinegarhq.Sober` (Sober) | 1.8.0 | flathub |

Runtime yang ikut ke-install (total ~4.1 GB di `/var/lib/flatpak`): `org.freedesktop.Platform`, `org.freedesktop.Platform.Compat.i386`, `org.freedesktop.Platform.GL.default` (beberapa versi Mesa 26.2.7/26.2.8 + Extra + GL32), `org.freedesktop.Platform.amd.amf`, `codecs-extra`, `org.gnome.Platform` 51, `org.kde.Platform`, `org.kde.KStyle.Adwaita`.

Bersihkan runtime yang nggak dipakai:

```bash
sudo flatpak uninstall --unused
```

Service user yang terkait: `flatpak-portal.service`, `flatpak-session-helper.service`, `flatpak-oci-authenticator.service` (static, otomatis).

## Verifikasi cepat

```bash
systemctl --user status waybar.service mako.service swaybg.service
waybar --version
mako --version
swaybg --version
pgrep -a swaybg   # harus showing ~/wallpaper/orange.png
flatpak list --app
```
