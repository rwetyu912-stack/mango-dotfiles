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

# --- Waybar (fallback) ---
install_text "config/waybar/config.jsonc" "$HOME/.config/waybar/config.jsonc"
install_text "config/waybar/style.css"   "$HOME/.config/waybar/style.css"

# --- Mangobar (bar utama, ringan, IPC-native MangoWC) ---
install_text "config/mangobar/config.jsonc" "$HOME/.config/mangobar/config.jsonc"
install_text "config/mangobar/style.css"   "$HOME/.config/mangobar/style.css"

# --- Mako ---
install_text "config/mako/config" "$HOME/.config/mako/config"

# --- Sembunyikan launcher yang nggak dipakai dari Fuzzel ---
for desktop in lstopo qv4l2 qvidcap xgps xgpsspeed foot footclient foot-server; do
    install_text "config/applications/$desktop.desktop" \
                 "$HOME/.local/share/applications/$desktop.desktop"
done
command -v update-desktop-database >/dev/null 2>&1 && \
    update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

# --- Theme sistem: fuzzel (juga dipakai rofimoji), foot, GTK ---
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

# --- Service systemd user ---
for svc in waybar mangobar swaybg mako; do
    install_text "config/systemd/user/$svc.service" "$HOME/.config/systemd/user/$svc.service"
done

# --- Scripts ---
for name in waybar-cpu waybar-notif waybar-window waybar-focus \
            rec-toggle clip-show powermenu shot vol-osd sddm-sync \
            setup-qylock papirus-orange; do
    install_bin "$name"
done

# --- Wallpaper ---
install -Dm644 "$REPO_DIR/wallpaper/orange.png" "$HOME/wallpaper/orange.png"
log "wallpaper $HOME/wallpaper/orange.png"

# --- Aktifkan service ---
if systemctl --user is-system-running >/dev/null 2>&1 || [[ -n "${XDG_RUNTIME_DIR:-}" ]]; then
    systemctl --user daemon-reload
    # mangobar = bar utama; waybar sengaja dimatikan (jangan dobel bar).
    systemctl --user disable --now waybar.service >/dev/null 2>&1 || true
    systemctl --user enable --now mangobar.service mako.service swaybg.service
    log "Service mangobar, mako, swaybg aktif & enabled (waybar dimatikan)"
else
    warn "User systemd belum jalan. Login ke session Wayland dulu, lalu jalankan:"
    warn "  systemctl --user daemon-reload && systemctl --user enable --now mangobar.service mako.service swaybg.service"
fi

log "Selesai! Sesuaikan config/mango/config.conf kalau hardware/keybind beda."
