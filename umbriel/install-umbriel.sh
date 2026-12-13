#!/usr/bin/env bash
# Pasang varian Waybar/Umbriel v1 dari repo mango-dotfiles.
# Tidak menyentuh config MangoWC — jadi bisa bolak-balik:
#   MangoWC : ./install.sh
#   Umbriel : ./umbriel/install-umbriel.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OLD_HOME="/home/topi"
NEW_HOME="$HOME"
BACKUP_DIR="$HOME/.config-backup-umbriel-$(date +%Y%m%d-%H%M%S)"

log() { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }

backup() {
    local dest="$1"
    [[ -e "$dest" ]] || return 0
    mkdir -p "$BACKUP_DIR/$(dirname "${dest#$HOME/}")"
    cp -a "$dest" "$BACKUP_DIR/${dest#$HOME/}"
}

install_text() {
    local src="$1" dest="$2"
    mkdir -p "$(dirname "$dest")"
    backup "$dest"
    sed "s|${OLD_HOME}|${NEW_HOME}|g" "$REPO_DIR/$src" > "$dest"
    log "config  $dest"
}

# Cek Umbriel
if ! command -v umbriel >/dev/null 2>&1; then
    warn "umbriel belum terpasang. Pasang dulu (AUR: umbriel) sebelum pakai config ini."
fi

log "Backup di: $BACKUP_DIR"

# --- Umbriel compositor ---
install_text "umbriel/config/umbriel/config.toml" "$HOME/.config/umbriel/config.toml"

# --- Waybar: module umbriel/* + style yang sama dengan varian Mango ---
install_text "umbriel/config/waybar/config.jsonc" "$HOME/.config/waybar/config.jsonc"
install_text "config/waybar/style.css"            "$HOME/.config/waybar/style.css"

# --- Script pendukung yang dipakai keybind/config ---
for name in waybar-cpu waybar-notif waybar-window waybar-focus \
            rec-toggle clip-show powermenu shot vol-osd; do
    src="$REPO_DIR/bin/$name"
    [[ -f "$src" ]] || continue
    dest="$HOME/.local/bin/$name"
    backup "$dest"
    install -Dm755 "$src" "$dest"
    log "script  $dest"
done

# --- Service sama seperti varian Mango ---
for svc in waybar swaybg mako; do
    install_text "config/systemd/user/$svc.service" "$HOME/.config/systemd/user/$svc.service"
done

install -Dm644 "$REPO_DIR/wallpaper/orange.png" "$HOME/wallpaper/orange.png"

# --- Validasi & aktifkan ---
if command -v umbriel >/dev/null 2>&1; then
    umbriel config validate || warn "Validasi gagal — cek ~/.config/umbriel/config.toml"
fi

if [[ -n "${XDG_RUNTIME_DIR:-}" ]]; then
    systemctl --user daemon-reload
    systemctl --user enable --now waybar.service mako.service swaybg.service
    log "Service waybar, mako, swaybg aktif & enabled"
else
    warn "Login ke session Umbriel dulu, lalu jalankan services secara manual."
fi

log "Selesai. Ganti DP-1 di config.toml kalau output kamu beda (umbriel outputs)."
log "Reload Umbriel: Mod+Ctrl+R atau: umbriel msg config-reload"
