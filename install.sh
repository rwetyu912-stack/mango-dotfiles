#!/usr/bin/env bash
# Install dotfiles MangoWM (Void Linux glibc + Waybar + Mako + swaybg + scripts)
# Usage: git clone <repo> && cd mango-dotfiles && ./install.sh
#
# Catatan: jalankan dari dalam session Wayland/Mango (biar systemctl --user aktif).
# Di Void Linux glibc dengan systemd, user service jalan lewat systemctl --user.
# Kalau pakai runit, service Wayland bisa dijalankan manual dari ~/.xinitrc / session file.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NEW_HOME="$HOME"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

log()  { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }
die()  { printf '\033[1;31m[x]\033[0m %s\n' "$*" >&2; exit 1; }

# --- Deteksi distro (hard-guard supaya tidak salah install di Arch) ---
if [[ -r /etc/os-release ]]; then
    # shellcheck disable=SC1091
    . /etc/os-release
    if [[ "${ID:-}" != "void" ]]; then
        die "Repo ini ditujukan untuk Void Linux (glibc), terdeteksi: ${PRETTY_NAME:-$ID}.
     Di Arch Linux gunakan repo Arch, bukan ini."
    fi
else
    warn "Tidak bisa baca /etc/os-release, lanjutkan dengan asumsi Void Linux."
fi

# Deteksi path lama yang masih tertulis di config (mis. /home/topi)
OLD_HOME="$(grep -rhoE '/home/[a-zA-Z0-9._-]+' \
    "$REPO_DIR/config" "$REPO_DIR/bin" 2>/dev/null | sort -u | head -1 || true)"
if [[ -z "$OLD_HOME" || "$OLD_HOME" == "$NEW_HOME" ]]; then
    OLD_HOME="/home/topi"
fi
log "Path template: $OLD_HOME -> $NEW_HOME"

# Backup file lama sebelum ditimpa
backup() {
    local dest="$1"
    [[ -e "$dest" ]] || return 0
    mkdir -p "$BACKUP_DIR/$(dirname "${dest#$HOME/}")"
    cp -a "$dest" "$BACKUP_DIR/${dest#$HOME/}"
}

# Copy file teks + ganti path lama dengan $HOME
install_text() {
    local src="$1" dest="$2"
    mkdir -p "$(dirname "$dest")"
    backup "$dest"
    sed "s|${OLD_HOME}|${NEW_HOME}|g" "$REPO_DIR/$src" > "$dest"
    log "config  $dest"
}

# Copy script executable + ganti path lama dengan $HOME
install_bin() {
    local name="$1"
    local src="$REPO_DIR/bin/$name"
    [[ -f "$src" ]] || return 0
    local dest="$HOME/.local/bin/$name"
    backup "$dest"
    sed "s|${OLD_HOME}|${NEW_HOME}|g" "$src" > "$dest"
    chmod 755 "$dest"
    log "script  $dest"
}

# Cek dependensi dasar (nama paket Void: mangowc, bukan mangowm)
for cmd in mangowc waybar mako swaybg systemctl; do
    command -v "$cmd" >/dev/null 2>&1 || \
        warn "$cmd belum terinstall. Jalankan: sudo xbps-install -S mangowc waybar mako swaybg"
done

log "Backup lama di: $BACKUP_DIR"

# --- Waybar ---
install_text "config/waybar/config.jsonc" "$HOME/.config/waybar/config.jsonc"
install_text "config/waybar/style.css"   "$HOME/.config/waybar/style.css"

# --- Mako ---
install_text "config/mako/config" "$HOME/.config/mako/config"

# --- Sembunyikan launcher yang nggak dipakai dari Fuzzel ---
for desktop in lstopo qv4l2 qvidcap xgps xgpsspeed foot footclient foot-server \
               assistant designer linguist qdbusviewer; do
    install_text "config/applications/$desktop.desktop" \
                 "$HOME/.local/share/applications/$desktop.desktop"
done
command -v update-desktop-database >/dev/null 2>&1 && \
    update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

# --- Theme sistem: fuzzel, foot, GTK ---
install_text "config/fuzzel/fuzzel.ini" "$HOME/.config/fuzzel/fuzzel.ini"
install_text "config/foot/foot.ini" "$HOME/.config/foot/foot.ini"
install_text "config/foot/orange-colors.ini" "$HOME/.config/foot/orange-colors.ini"
install_text "config/gtk-3.0/settings.ini" "$HOME/.config/gtk-3.0/settings.ini"
install_text "config/gtk-3.0/gtk.css" "$HOME/.config/gtk-3.0/gtk.css"
install_text "config/gtk-3.0/orange-colors.css" "$HOME/.config/gtk-3.0/orange-colors.css"
install_text "config/gtk-4.0/settings.ini" "$HOME/.config/gtk-4.0/settings.ini"
install_text "config/gtk-4.0/gtk.css" "$HOME/.config/gtk-4.0/gtk.css"

# --- MangoWM ---
install_text "config/mango/config.conf" "$HOME/.config/mango/config.conf"

# --- Fish & Swaylock & Fastfetch ---
install_text "config/fish/config.fish" "$HOME/.config/fish/config.fish"
install_text "config/fish/colors.fish" "$HOME/.config/fish/colors.fish"
install_text "config/fish/conf.d/cliphist.fish" "$HOME/.config/fish/conf.d/cliphist.fish"
install_text "config/swaylock/config" "$HOME/.config/swaylock/config"
install_text "config/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"

# --- Matugen templates ---
for tpl in fish.ini foot.ini mako.conf mango.conf waybar.css; do
    install_text "config/matugen/templates/$tpl" "$HOME/.config/matugen/templates/$tpl"
done

# --- Service + timer systemd user ---
for unit in "$REPO_DIR"/config/systemd/user/*; do
    [[ -f "$unit" ]] || continue
    install_text "config/systemd/user/$(basename "$unit")" \
                 "$HOME/.config/systemd/user/$(basename "$unit")"
done

# --- Scripts (semua file di bin/) ---
for src in "$REPO_DIR"/bin/*; do
    [[ -f "$src" ]] || continue
    install_bin "$(basename "$src")"
done

# --- Wallpaper (semua file di wallpaper/) ---
mkdir -p "$HOME/wallpaper"
cp "$REPO_DIR"/wallpaper/* "$HOME/wallpaper/"
log "wallpaper -> $HOME/wallpaper/ ($(ls "$REPO_DIR"/wallpaper | wc -l) file)"

# Symlink stabil buat swaybg.service (unit selalu nunjuk ke current.png)
if [[ -f "$HOME/wallpaper/hujan.png" ]]; then
    ln -sfn hujan.png "$HOME/wallpaper/current.png"
elif [[ -f "$HOME/wallpaper/orange.png" ]]; then
    ln -sfn orange.png "$HOME/wallpaper/current.png"
fi
log "wallpaper aktif: $HOME/wallpaper/current.png -> $(readlink "$HOME/wallpaper/current.png" 2>/dev/null || echo '?')"

# --- Aktifkan service user ---
if command -v systemctl >/dev/null 2>&1 \
   && [[ -n "${XDG_RUNTIME_DIR:-}" ]] \
   && systemctl --user is-system-running >/dev/null 2>&1; then
    # Void Linux glibc dengan systemd
    systemctl --user daemon-reload
    systemctl --user enable --now waybar.service mako.service swaybg.service
    systemctl --user enable --now cliphist.service
    systemctl --user enable --now void-update-check.timer void-auto-update.timer wallpaper-rotate.timer
    log "Service waybar, mako, swaybg, cliphist + timer Void aktif & enabled"
elif [[ -d /etc/runit/sv ]]; then
    # Void Linux default: runit (tidak ada systemctl --user)
    warn "Void memakai runit (user systemd tidak aktif)."
    warn "Jalankan desktop dari session Mango/Wayland, lalu di autostart Mango tambahkan:"
    warn "  ~/.local/bin/start-mango-services   (di-install otomatis bareng repo ini)"
    warn "Atau jalankan manual sekali:"
    warn "  waybar & mako & swaybg -i ~/wallpaper/current.png -m fill &"
else
    warn "User systemd belum jalan. Login ke session Wayland/Mango (bukan XFCE/X11) dulu, lalu:"
    warn "  systemctl --user daemon-reload"
    warn "  systemctl --user enable --now waybar.service mako.service swaybg.service cliphist.service"
    warn "  systemctl --user enable --now void-update-check.timer void-auto-update.timer wallpaper-rotate.timer"
fi

log "Selesai! Pastikan login lewat session Mango (Wayland), bukan XFCE/X11."
log "Sesuaikan config/mango/config.conf kalau hardware/keybind beda."
