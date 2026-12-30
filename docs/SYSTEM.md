# System profile (arsip mesin referensi lama — Arch)

[English](SYSTEM.en.md) · [Bahasa Indonesia](SYSTEM.md)

> **Catatan:** dokumen ini adalah hasil audit mesin **Arch Linux** yang dulu dipakai saat repo ini dibuat.
> Target repo sekarang adalah **Void Linux glibc** — untuk setup saat ini pakai [`PACKAGES.md`](PACKAGES.md)
> dan [`TROUBLESHOOTING.md`](TROUBLESHOOTING.md). Angka versi & asal paket di bawah sudah tidak berlaku di Void.

## Mesin

| Item | Value |
|---|---|
| OS | Arch Linux (rolling) |
| Kernel | `7.3.7-arch1-1` |
| CPU | Intel Xeon E3-1230 v2 @ 3.30GHz (4 core / 8 thread) |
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
| Memori | 7.7 GiB |
| Disk `/` | 465 GB (427 GB free saat audit) |

## Software desktop

| Paket | Versi |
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

**Asal paket:** 717 paket total — 195 dari `core`, 510 dari `extra`, 8 dari `multilib`, 4 dari AUR/manual (`paru-bin`, `localsend-bin`, `papirus-folders`, `pcsx2-latest-bin`). Semua paket desktop di tabel di atas berasal dari `extra`, termasuk `librewolf`. Detail di [`PACKAGES.md`](PACKAGES.md).

**Flatpak:** 1.18.6, remote `flathub` (system). Satu aplikasi: `org.vinegarhq.Sober` 1.8.0. Runtime ~4.1 GB di `/var/lib/flatpak`.

## Service

**User (enabled):** `waybar.service`, `mako.service`, `swaybg.service`, `wireplumber.service`, `pipewire.socket`, `pipewire-pulse.socket`, `xdg-user-dirs.service`, `p11-kit-server.socket`.

**System (enabled):** `NetworkManager.service`, `sddm.service`, `sshd.service`.

Semua service desktop di repo ini sudah `enabled` — otomatis jalan tiap login, tidak perlu reboot kalau cuma ganti config/CSS.

## Peta konfigurasi

| File di repo | Target di sistem |
|---|---|
| `config/waybar/config.jsonc` | `~/.config/waybar/config.jsonc` |
| `config/waybar/style.css` | `~/.config/waybar/style.css` |
| `config/mako/config` | `~/.config/mako/config` |
| `config/fuzzel/fuzzel.ini` | `~/.config/fuzzel/fuzzel.ini` (juga dipakai rofimoji) |
| `config/foot/*` | `~/.config/foot/` |
| `config/gtk-3.0/*`, `config/gtk-4.0/*` | `~/.config/gtk-3.0/`, `~/.config/gtk-4.0/` |
| `config/mango/config.conf` | `~/.config/mango/config.conf` |
| `config/systemd/user/*.service` | `~/.config/systemd/user/` |
| `bin/*` | `~/.local/bin/` |
| `wallpaper/orange.png` | `~/wallpaper/orange.png` |

## Script di `bin/` (dipasang otomatis)

| Script | Fungsi |
|---|---|
| `waybar-cpu` | persentase CPU dari `/proc/stat` |
| `waybar-notif` | jumlah notifikasi Mako (JSON via `makoctl`) |
| `waybar-window` | `app_id` window yang di-focus |
| `waybar-focus` | detail app window yang di-focus |
| `clip-show` | tampilkan isi clipboard via notifikasi |
| `powermenu` | menu power via `fuzzel --dmenu` |
| `vol-osd` | volume + OSD bar tanpa animasi |
| `rec-toggle` | start/stop rekam layar (`wf-recorder`) |
| `shot` | screenshot via `grim` / `slurp` + auto-copy ke clipboard |
| `sddm-sync` | sync wallpaper + aksen ke tema SDDM (butuh sudo) |
| `setup-qylock` | pasang tema SDDM `material-you-dark` (butuh sudo) |
| `papirus-orange` | salin tema Papirus ke user-local + warna folder jadi orange (tanpa sudo) |

## `extras/` (opsional, tidak dipasang otomatis)

| File | Fungsi |
|---|---|
| `fish/config.fish` | abbreviation Fish (`i`, `u`, `s`, `g`, `m`, ...), `y` wrapper Yazi, PATH |
| `bin/switch-network` | pindah systemd-networkd → NetworkManager |
| `bin/peras-disk` | optimasi I/O & boot untuk HDD (butuh sudo) |
| `bin/journal-cap` | batasi ukuran journald (butuh sudo) |
| `bin/zram-max` | optimasi zram (butuh sudo + reboot) |
| `bin/rmbg` | hapus background gambar via `rembg` |

Cara pakai extras (manual):

```bash
cp extras/fish/config.fish ~/.config/fish/config.fish
cp extras/bin/* ~/.local/bin/ && chmod +x ~/.local/bin/*
```

## Catatan

- Config MangoWC dibuat standalone di satu file `config/mango/config.conf` — tidak ada file generated.
- `shot` membutuhkan `grim` (+ `slurp` untuk mode `window`/`select`). Sudah terpasang di mesin ini (`grim 1.5.0-2`, `slurp 1.5.0-2`) dan sudah ditest.
- Path di repo ditulis dengan `/home/topi`; `install.sh` otomatis menggantinya ke `$HOME`.
- Wallpaper aktif: `~/wallpaper/orange.png`, dijalankan `swaybg -m fill`.
- Emoji picker: `Super + .` → `rofimoji --selector fuzzel --action copy --clipboarder wl-copy`.
