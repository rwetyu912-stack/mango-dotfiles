# Troubleshooting — Mango doesn't render / errors

[English](TROUBLESHOOTING.en.md) · [Bahasa Indonesia](TROUBLESHOOTING.md)

## 1. Mango doesn't render at all

**Most common cause:** you're logged into **XFCE / X11**, not a **Mango (Wayland)** session.
`~/.config/mango/config.conf` is only read by the `mangowc` compositor, not XFCE.

Check your session:
```bash
echo "$XDG_SESSION_TYPE $XDG_CURRENT_DESKTOP $WAYLAND_DISPLAY"
```
Expected: `wayland mango wayland-0` (or `wayland-1`).

If it shows `x11 XFCE` / empty `WAYLAND_DISPLAY`:
- Log out and pick the **Mango** / **MangoWM** session in SDDM (not XFCE)
- Or from a TTY: `dbus-launch mangowc` for a quick test

## 2. `mangowc: command not found`

On Void Linux the package is **`mangowc`** (not `mangowm`, which is the Arch name):
```bash
sudo xbps-install -S mangowc
command -v mangowc
```
Make sure the glibc repo is enabled:
```bash
xbps-query -Rs mangowc
```
If nothing shows up, check `/etc/xbps.d/*.conf` isn't pointing at `/current/musl`.

## 3. Waybar / Mako / Swaybg don't start

```bash
systemctl --user daemon-reload
systemctl --user enable --now waybar.service mako.service swaybg.service
systemctl --user status waybar.service mako.service swaybg.service
```
If `systemctl --user` says systemd wasn't booted, you're on **runit** (Void's default).
Start them from the Mango session instead:
```bash
~/.local/bin/start-mango-services
```
Add that command to your Mango session autostart / `~/.config/mango/autostart`.

`swaybg.service` uses `%h/wallpaper/current.png`. Verify the symlink:
```bash
ls -l ~/wallpaper/current.png
ln -sfn hujan.png ~/wallpaper/current.png   # if missing
```

## 4. Shortcuts don't work (screenshot, record, volume OSD)

```bash
for c in grim slurp wf-recorder wl-copy wpctl notify-send; do
  command -v "$c" || echo "MISSING: $c"
done
sudo xbps-install -S grim slurp wf-recorder wl-clipboard wireplumber libnotify
```
Then relogin to reload Mango keybinds.

## 5. `install.sh` says "for Void Linux only"

That's an intentional guard — this repo must **not** be run on Arch.
If you're actually on Void but detection failed, check `/etc/os-release` has `ID=void`.

## 6. Volume OSD on Wayland / Mango

`bindl=none,XF86AudioRaiseVolume,spawn,.../vol-osd up` uses `wpctl` + `notify-send` (Mako).
Make sure `wireplumber`, `pipewire`, and `mako` are running:
```bash
systemctl --user status pipewire wireplumber mako.service
~/.local/bin/vol-osd status
```
On **XFCE** (not Mango), volume OSD uses `xfce4-pulseaudio-plugin` or
`xfce4-volumed-pulse` instead of the Mango config.

## 7. Quick checklist

```bash
echo "$XDG_SESSION_TYPE $XDG_CURRENT_DESKTOP"   # wayland mango
command -v mangowc waybar mako swaybg wpctl grim slurp
systemctl --user is-active waybar mako swaybg
ls -l ~/wallpaper/current.png
```
