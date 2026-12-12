#!/usr/bin/env bash
# Install dotfiles MangoWC (Waybar + Mako + swaybg + scripts)
# Usage: git clone <repo> && cd mango-dotfiles && ./install.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OLD_HOME="/home/topi"
NEW_HOME="$HOME"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

log() { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }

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

# Copy script executable
install_bin() {
    local name="$1"
    local src="$REPO_DIR/bin/$name"
    [[ -f "$src" ]] || return 0
    local dest="$HOME/.local/bin/$name"
    backup "$dest"
    install -Dm755 "$src" "$dest"
    log "script  $dest"
}

# Cek dependensi dasar
for cmd in waybar mako swaybg systemctl; do
    command -v "$cmd" >/dev/null 2>&1 || warn "$cmd belum terinstall (install dulu paketnya)"
done

log "Backup lama di: $BACKUP_DIR"

# --- Waybar ---
install_text "config/waybar/config.jsonc" "$HOME/.config/waybar/config.jsonc"
install_text "config/waybar/style.css"   "$HOME/.config/waybar/style.css"

# --- Mako ---
install_text "config/mako/config" "$HOME/.config/mako/config"

# --- MangoWM ---
install_text "config/mango/config.conf" "$HOME/.config/mango/config.conf"
install_text "config/mango/user.conf"   "$HOME/.config/mango/user.conf"
for f in "$REPO_DIR"/config/mango/dms/*.conf; do
    install_text "config/mango/dms/$(basename "$f")" "$HOME/.config/mango/dms/$(basename "$f")"
done

# --- Service systemd user ---
for svc in waybar swaybg mako; do
    install_text "config/systemd/user/$svc.service" "$HOME/.config/systemd/user/$svc.service"
done

# --- Scripts ---
for name in waybar-cpu waybar-notif waybar-window waybar-focus \
            rec-toggle clip-show powermenu shot vol-osd sddm-sync \
            setup-dux-files setup-qylock; do
    install_bin "$name"
done

# --- Wallpaper ---
install -Dm644 "$REPO_DIR/wallpaper/orange.png" "$HOME/wallpaper/orange.png"
log "wallpaper $HOME/wallpaper/orange.png"

# --- Aktifkan service ---
if systemctl --user is-system-running >/dev/null 2>&1 || [[ -n "${XDG_RUNTIME_DIR:-}" ]]; then
    systemctl --user daemon-reload
    systemctl --user enable --now waybar.service mako.service swaybg.service
    log "Service waybar, mako, swaybg aktif & enabled"
else
    warn "User systemd belum jalan. Login ke session Wayland dulu, lalu jalankan:"
    warn "  systemctl --user daemon-reload && systemctl --user enable --now waybar.service mako.service swaybg.service"
fi

log "Selesai! Sesuaikan dms/outputs.conf & dms/input.conf kalau hardware beda."
