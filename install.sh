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

# --- Sembunyikan launcher yang nggak dipakai dari Fuzzel ---
for desktop in lstopo qv4l2 qvidcap xgps xgpsspeed foot footclient foot-server \
               assistant designer linguist qdbusviewer; do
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

# --- Fish & Swaylock (warna dari palet wallpaper, lihat docs/THEME.md) ---
install_text "config/fish/config.fish" "$HOME/.config/fish/config.fish"
install_text "config/fish/colors.fish" "$HOME/.config/fish/colors.fish"
install_text "config/swaylock/config" "$HOME/.config/swaylock/config"
install_text "config/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"

# --- Service systemd user ---
for svc in waybar swaybg mako; do
    install_text "config/systemd/user/$svc.service" "$HOME/.config/systemd/user/$svc.service"
done

# --- Scripts ---
for name in waybar-cpu waybar-notif waybar-window waybar-focus \
            rec-toggle clip-show powermenu shot vol-osd sddm-sync \
            setup-qylock papirus-orange set-wallpaper apply-fastfetch; do
    install_bin "$name"
done

# --- Wallpaper (semua file di wallpaper/) ---
mkdir -p "$HOME/wallpaper"
cp "$REPO_DIR"/wallpaper/* "$HOME/wallpaper/"
log "wallpaper -> $HOME/wallpaper/ ($(ls "$REPO_DIR"/wallpaper | wc -l) file)"

# Symlink stabil buat swaybg.service (unit selalu nunjuk ke current.png,
# set-wallpaper tinggal ganti symlink ini). Tanpa ini service gagal start
# di instalasi fresh sampai set-wallpaper jalan sekali.
if [[ -f "$HOME/wallpaper/hujan.png" ]]; then
    ln -sfn hujan.png "$HOME/wallpaper/current.png"
elif [[ -f "$HOME/wallpaper/orange.png" ]]; then
    ln -sfn orange.png "$HOME/wallpaper/current.png"
fi
log "wallpaper aktif: $HOME/wallpaper/current.png -> $(readlink "$HOME/wallpaper/current.png" 2>/dev/null || echo '?')"

# --- Aktifkan service ---
if systemctl --user is-system-running >/dev/null 2>&1 || [[ -n "${XDG_RUNTIME_DIR:-}" ]]; then
    systemctl --user daemon-reload
    systemctl --user enable --now waybar.service mako.service swaybg.service
    log "Service waybar, mako, swaybg aktif & enabled"
else
    warn "User systemd belum jalan. Login ke session Wayland dulu, lalu jalankan:"
    warn "  systemctl --user daemon-reload && systemctl --user enable --now waybar.service mako.service swaybg.service"
fi

log "Selesai! Sesuaikan config/mango/config.conf kalau hardware/keybind beda."
