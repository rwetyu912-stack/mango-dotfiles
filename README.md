# mango-dotfiles

[English](README.en.md) · [Bahasa Indonesia](README.md)

[![Void Linux](https://img.shields.io/badge/Void%20Linux-glibc-4786b3?logo=voidlinux&logoColor=white)](https://voidlinux.org/) [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Kumpulan config desktop **MangoWC + Waybar + Mako** dengan tema flat warna **orange** (sinkron dari `orange.png`), plus varian **rewrite untuk Umbriel v1** (compositor dari Noctalia).

Tinggal clone, jalankan `install.sh`, dan desktop langsung jadi. 🧡

Mau pindah ke Umbriel? Pakai repo terpisah: [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles).

Maintained by [@rwetyu912-stack](https://github.com/rwetyu912-stack).

## Isi

```
config/
├── waybar/
│   ├── config.jsonc     # layout: user │ workspaces │ window … network │ notif │ kernel │ cpu │ ram │ clock
│   └── style.css        # flat, separator │ pendek di tengah, opacity 1
├── mako/config          # notifikasi warna orange
├── mango/config.conf    # config MangoWC standalone: warna, input, blur, keybind
└── systemd/user/
    ├── waybar.service
    ├── swaybg.service   # wallpaper orange.png
    └── mako.service
bin/                     # waybar-cpu, waybar-notif, shot, rec-toggle, dll
extras/                  # fish config + maintenance scripts (opsional)
docs/                    # SYSTEM.md + PACKAGES.md
wallpaper/orange.png
install.sh
```

## Dokumentasi

- [`docs/SYSTEM.md`](docs/SYSTEM.md) — spesifikasi mesin, versi paket, service, peta config, daftar script
- [`docs/PACKAGES.md`](docs/PACKAGES.md) — checklist paket untuk setup dari Void Linux glibc bersih
- [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md) — Mango nggak render, session Wayland, dependency kurang
- [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles) — rewrite untuk Umbriel v1 (repo terpisah)
- [`opencode-memory`](https://github.com/rwetyu912-stack/opencode-memory) — arsip memory + chat OpenCode (`restore.sh`)

Semua pengaturan MangoWC ada di satu `config.conf` — tidak ada file generated, tidak ada tool tambahan.

## Palet warna (dari `orange.png`)

| Peran | Hex |
|---|---|
| Background bar / notif | `#2d120a` |
| Teks utama (orange di-lighten) | `#f8d9b6` |
| Aksen / user / workspace | `#e8810c` |
| Hover workspace | `#692202` |
| Workspace kosong | `#b98567` |
| Urgent / disconnected | `#eea049` |
| Separator | `#b64c03` |
| Widget kanan — kernel | `#e8810c` |
| Widget kanan — CPU | `#e37a0d` |
| Widget kanan — RAM | `#d8670a` |
| Widget kanan — clock | `#cb5902` |
| Border MangoWC | `0xa07d68ff` |
| Focus MangoWC | `0xe8810cff` |

## Install

```bash
git clone https://github.com/rwetyu912-stack/mango-dotfiles.git
cd mango-dotfiles
./install.sh
```

Script ini akan:

- menolak install kalau bukan Void Linux (guard distro)
- backup config lama ke `~/.config-backup-<timestamp>/`
- menyalin config + semua script + semua unit systemd user, mengganti path lama otomatis ke `$HOME`
- copy wallpaper ke `~/wallpaper/` + symlink `current.png`
- `daemon-reload` + `enable --now` service `waybar`, `mako`, `swaybg`, `cliphist` + timer

**Catatan:** jalankan dari dalam session Wayland/Mango (biar `systemctl --user` aktif).
Nama paket Mango di Void adalah **`mangowc`** (bukan `mangowm`): `sudo xbps-install -S mangowc`.

## Dependensi

- `mangowc`, `waybar`, `mako`, `swaybg`, `xorg-server-xwayland`
- `xbps-install -Svu` → lihat [`docs/PACKAGES.md`](docs/PACKAGES.md)
- Font: **JetBrainsMono Nerd Font**
- Screenshot: `grim` + `slurp`
- Script pendukung: `wf-recorder`, `wl-copy`, `librewolf`, `thunar`, `foot`, `makoctl`, `python3`

## Penyesuaian di mesin baru

- `config/mango/config.conf` — keybind, warna, input/trackpad, app favorit
- `config/waybar/config.jsonc` — modul & format bar
- `config/waybar/style.css` — warna & separator
- `wallpaper/orange.png` — ganti kalau mau wallpaper lain, lalu sesuaikan `config/systemd/user/swaybg.service`
- Screenshot (`Super+S` dll) tersimpan di `~/Pictures/Screenshots/` dan otomatis masuk clipboard (`image/png`) — tinggal `Ctrl+V`
- Tema sistem ikut sinkron: fuzzel (juga dipakai rofimoji), foot, GTK3/4, Mako, dan border MangoWC pakai palet `orange.png` yang sama
- Ganti wallpaper + sync tema sekaligus: `set-wallpaper ~/wallpaper/nama.png` (Waybar, fuzzel, MangoWC, foot, mako, GTK, fish, swaylock, folder Papirus) — detail di [`docs/THEME.md`](docs/THEME.md)
- Border jendela dimatikan (`border_px=0`) — nggak ada ring di sekitar program
- Widget `custom/host` (`user@host ~`, tanpa `>`) tampil di Waybar kiri, antara workspace & window, dipisah separator `│`. Dinamis dari `whoami` + `uname -n`.
- Workspace tampil berderet `1 2 3 … 9` (semua, termasuk yang kosong — abu-abu). Separator di kiri workspace tetap dihapus.
- Folder Thunar (Papirus-Dark) diwarnai orange lewat `bin/papirus-orange` — tanpa sudo, theme disalin ke `~/.local/share/icons/`
- Fuzzel menyembunyikan entri `qv4l2`, `qvidcap`, `xgps`, `xgpsspeed`, `lstopo`, `Foot`, `Foot Client`, `Foot Server`, `Qt Assistant`, `Qt Widgets Designer`, `Qt Linguist`, `Qt D-Bus Viewer` lewat override `NoDisplay=true` di `~/.local/share/applications/`
- Detail Waybar & filosofi polish-nya: [`docs/WAYBAR.md`](docs/WAYBAR.md)

## Update nanti

```bash
cd mango-dotfiles && git pull && ./install.sh
```
