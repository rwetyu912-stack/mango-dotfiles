# Troubleshooting — Mango tidak render / error

[English](TROUBLESHOOTING.en.md) · [Bahasa Indonesia](TROUBLESHOOTING.md)

## 1. Mango tidak render sama sekali

**Penyebab paling umum:** kamu login ke **XFCE / X11**, bukan session **Mango (Wayland)**.
Config `~/.config/mango/config.conf` hanya dibaca oleh compositor `mangowc`, bukan XFCE.

Cek session aktif:
```bash
echo "$XDG_SESSION_TYPE $XDG_CURRENT_DESKTOP $WAYLAND_DISPLAY"
```
Harus keluar: `wayland mango wayland-0` (atau `wayland-1`).

Kalau keluar `x11 XFCE` / `WAYLAND_DISPLAY` kosong:
- Logout → di SDDM pilih session **Mango** / **MangoWM** (bukan XFCE)
- Atau dari TTY: `dbus-launch mangowc` untuk tes cepat

## 2. `mangowc: command not found`

Paket di Void Linux bernama **`mangowc`** (bukan `mangowm`, itu nama Arch):
```bash
sudo xbps-install -S mangowc
command -v mangowc
```
Pastikan repo glibc aktif:
```bash
xbps-query -Rs mangowc
```
Kalau tidak ketemu, cek `/etc/xbps.d/*.conf` jangan sampai nunjuk `/current/musl`.

## 3. Waybar / Mako / Swaybg tidak muncul

```bash
systemctl --user daemon-reload
systemctl --user enable --now waybar.service mako.service swaybg.service
systemctl --user status waybar.service mako.service swaybg.service
```
Kalau `systemctl --user` error "System has not been booted with systemd", kamu pakai **runit** (default Void).
Jalankan manual di session Mango:
```bash
~/.local/bin/start-mango-services
```
Tambahkan perintah itu ke autostart session Mango / `~/.config/mango/autostart`.

`swaybg.service` memakai `%h/wallpaper/current.png`. Pastikan symlink ada:
```bash
ls -l ~/wallpaper/current.png
# kalau belum ada:
ln -sfn hujan.png ~/wallpaper/current.png
```

## 4. Shortcut tidak jalan (screenshot, record, volume OSD)

Cek dependency:
```bash
for c in grim slurp wf-recorder wl-copy wpctl notify-send; do
  command -v "$c" || echo "MISSING: $c"
done
```
Install yang kurang:
```bash
sudo xbps-install -S grim slurp wf-recorder wl-clipboard wireplumber libnotify
```
Lalu reload Mango (logout/login, atau restart compositor).

## 5. `install.sh` bilang "ditujukan untuk Void Linux"

Itu guard sengaja: repo ini **tidak** boleh dijalankan di Arch.
Kalau mesinmu Arch, jangan pakai repo ini. Kalau mesinmu Void tapi deteksi salah,
cek `/etc/os-release` harus berisi `ID=void`.

## 6. OSD volume di Wayland / Mango

`bindl=none,XF86AudioRaiseVolume,spawn,.../vol-osd up` di `config.conf` memakai `wpctl` + `notify-send` (Mako).
Pastikan `wireplumber`, `pipewire`, `mako` jalan:
```bash
systemctl --user status pipewire wireplumber mako.service
~/.local/bin/vol-osd status
```
Kalau di **XFCE** (bukan Mango), OSD volume memakai `xfce4-pulseaudio-plugin` atau
`xfce4-volumed-pulse`, bukan config Mango.

## 7. Checklist cepat

```bash
echo "$XDG_SESSION_TYPE $XDG_CURRENT_DESKTOP"   # wayland mango
command -v mangowc waybar mako swaybg wpctl grim slurp
systemctl --user is-active waybar mako swaybg
ls -l ~/wallpaper/current.png
```
