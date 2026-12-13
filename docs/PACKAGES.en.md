# Package checklist

[English](PACKAGES.en.md) · [Bahasa Indonesia](PACKAGES.md)

Packages installed on the reference machine. Use this to set up a fresh Arch install.

## Core desktop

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

> `grim` and `slurp` are used by `bin/shot`. `wl-clipboard` provides `wl-paste`/`wl-copy` for `clip-show` and the emoji picker. `wpctl` is a command from `wireplumber`, not a package.

## AUR / manual (via paru)

```bash
paru -S --needed \
  paru-bin localsend-bin \
  papirus-folders pcsx2-latest-bin
```

> `librewolf` is **not** AUR — it is in the official `extra` repo. `paru-bin` is the AUR package that provides the `paru` command.

## Font

Make sure the Nerd font renders correctly:

```bash
fc-cache -fv
fc-match "JetBrainsMono Nerd Font"
```

Expected output: `JetBrainsMonoNerdFont-Regular.ttf`.

## Umbriel v1 (rewrite variant)

The Umbriel config lives in a separate repo: [`umbriel-dotfiles`](https://github.com/rwetyu912-stack/umbriel-dotfiles).

It is available in the official `extra` repo (audit: `umbriel 1.0.0-1`, `xdg-desktop-portal-umbriel 1.0.0-2`, `noctalia 5.7.0-1`):

```bash
sudo pacman -S --needed umbriel xdg-desktop-portal-umbriel noctalia
```

Waybar 0.16.0+ already provides the `umbriel/workspaces` and `umbriel/window` modules (no patch needed).

## Optional (for scripts in `extras/`)

```bash
sudo pacman -S --needed \
  yazi rembg qt6-5compat   # yazi, rmbg, qylock SDDM theme
```

> On Arch the Python package is named `python` (provides `python3`). `rembg` can also be installed via `pipx install rembg`.

## Package origins (audit results)

Total **717 packages**:

| Source | Count | Notes |
|---|---|---|
| `core` | 195 | base system packages |
| `extra` | 510 | includes all desktop packages above |
| `multilib` | 8 | 32-bit libraries (Steam, wine, etc.) |
| AUR / manual | 4 | `paru-bin`, `localsend-bin`, `papirus-folders`, `pcsx2-latest-bin` |

Active repos in `/etc/pacman.conf`: `core`, `extra`, `multilib`. Orphans: none.

Check package origins:

```bash
pacman -Qn          # packages from official repos
pacman -Qm          # foreign packages (AUR / manual)
pacman -Sl          # list packages per repo
```

Example: `waybar`, `mako`, `mangowm`, `swaybg`, `foot`, `fuzzel`, `grim`, `slurp`, `matugen`, `librewolf`, `fish`, `ttf-jetbrains-mono-nerd` all come from `extra`.

## Flatpak

Flatpak 1.18.6 is installed, with one remote:

| Remote | URL | Scope |
|---|---|---|
| `flathub` | `https://dl.flathub.org/repo/` | system |

Installed Flatpak app:

| App | Version | Origin |
|---|---|---|
| `org.vinegarhq.Sober` (Sober) | 1.8.0 | flathub |

Runtimes installed alongside it (~4.1 GB in `/var/lib/flatpak`): `org.freedesktop.Platform`, `org.freedesktop.Platform.Compat.i386`, `org.freedesktop.Platform.GL.default` (several Mesa 26.2.7/26.2.8 + Extra + GL32 versions), `org.freedesktop.Platform.amd.amf`, `codecs-extra`, `org.gnome.Platform` 51, `org.kde.Platform`, `org.kde.KStyle.Adwaita`.

Remove unused runtimes:

```bash
sudo flatpak uninstall --unused
```

Related user services: `flatpak-portal.service`, `flatpak-session-helper.service`, `flatpak-oci-authenticator.service` (static, started automatically).

## Quick verification

```bash
systemctl --user status waybar.service mako.service swaybg.service
waybar --version
mako --version
swaybg --version
pgrep -a swaybg   # should show ~/wallpaper/orange.png
flatpak list --app
```
