# mango-dotfiles

Kumpulan config desktop **MangoWC + Waybar + Mako** dengan tema flat warna **orange** (sinkron dari `orange.png`).

Tinggal clone, jalankan `install.sh`, dan desktop langsung jadi. 🧡

Maintained by [@rwetyu912-stack](https://github.com/rwetyu912-stack).

## Isi

```
config/
├── waybar/
│   ├── config.jsonc     # layout: user │ workspaces │ window … network │ notif │ kernel │ cpu │ ram │ clock
│   └── style.css        # flat, separator │ pendek di tengah, opacity 1
├── mako/config          # notifikasi warna orange
├── mango/
│   ├── config.conf
│   ├── user.conf        # blur, flat border, keybind user
│   └── dms/             # binds, colors, cursor, input, layout, outputs, windowrules
└── systemd/user/
    ├── waybar.service
    ├── swaybg.service   # wallpaper orange.png
    └── mako.service
bin/                     # waybar-cpu, waybar-notif, waybar-window, rec-toggle, dll
wallpaper/orange.png
install.sh
```

## Palet warna (dari `orange.png`)

| Peran | Hex |
|---|---|
| Background bar / notif | `#2d120a` |
| Aksen (orange) | `#e8810c` |
| Teks utama | `#f3e3d7` |
| Hover | `#692202` |
| Muted (CPU/RAM) | `#dcbba9` |
| Separator | `#a07d68` |

## Install

```bash
git clone https://github.com/rwetyu912-stack/mango-dotfiles.git
cd mango-dotfiles
chmod +x install.sh
./install.sh
```

Script ini akan:

- backup config lama ke `~/.config-backup-<timestamp>/`
- menyalin config + script, mengganti path `/home/topi` otomatis ke `$HOME`
- copy wallpaper ke `~/wallpaper/orange.png`
- `daemon-reload` + `enable --now` service `waybar`, `mako`, `swaybg`

**Catatan:** jalankan dari dalam session Wayland/MangoWC (biar `systemctl --user` aktif).

## Dependensi

- `waybar`, `mako`, `swaybg`
- `mangowc` / MangoWC + DMS
- Font: **JetBrainsMono Nerd Font**
- Script pendukung: `wf-recorder`, `wl-copy`, `librewolf`, `thunar`, `foot`, `makoctl`, `python3`

## Penyesuaian di mesin baru

- `config/mango/dms/outputs.conf` — monitor/output (kosong di mesin ini, auto)
- `config/mango/dms/input.conf` — device input (bisa beda di laptop)
- `config/mango/user.conf` — keybind & app favorit (browser, terminal, file manager)
- `wallpaper/orange.png` — ganti kalau mau wallpaper lain, lalu sesuaikan `config/systemd/user/swaybg.service`

## Update nanti

```bash
cd mango-dotfiles && git pull && ./install.sh
```
