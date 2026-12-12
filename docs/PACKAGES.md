# Package checklist

Daftar paket yang terpasang di mesin referensi. Pakai ini kalau mau setup dari Arch bersih.

## Inti desktop

```bash
sudo pacman -S --needed \
  mangowm waybar mako swaybg swaylock \
  foot fuzzel thunar thunar-archive-plugin \
  wf-recorder grim slurp wl-clipboard \
  playerctl wpctl wireplumber pipewire pipewire-pulse \
  networkmanager sddm \
  ttf-jetbrains-mono-nerd fish \
  micro python3 jq
```

> `grim` dan `slurp` dipakai `bin/shot`. `wl-clipboard` (`wl-paste`/`wl-copy`) dipakai `clip-show` dan emoji picker.

## AUR (via paru)

```bash
paru -S --needed \
  paru-bin librewolf localsend-bin \
  papirus-folders pcsx2-latest-bin
```

## Font

Pastikan font Nerd bisa dirender:

```bash
fc-cache -fv
fc-match "JetBrainsMono Nerd Font"
```

Output yang diharapkan: `JetBrainsMonoNerdFont-Regular.ttf`.

## Opsional (sesuai script di `extras/`)

```bash
sudo pacman -S --needed \
  yazi rembg qt6-5compat   # yazi, rmbg, tema SDDM qylock
```

## Verifikasi cepat

```bash
systemctl --user status waybar.service mako.service swaybg.service
waybar --version
mako --version
swaybg --version
pgrep -a swaybg   # harus showing ~/wallpaper/orange.png
```
