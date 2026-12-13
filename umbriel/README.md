# Umbriel v1 rewrite

Varian config **Umbriel** (Wayland compositor dari Noctalia) dengan tema flat orange yang sama seperti varian MangoWC.

> Umbriel v1.0.0 rilis 8 Des 2026. Repo resmi: [`noctalia-dev/umbriel`](https://github.com/noctalia-dev/umbriel). Dokumentasi: <https://docs.noctalia.dev/umbriel/>.

## Isi

```
umbriel/
├── README.md                       # ini
├── install-umbriel.sh              # pasang varian ini
├── config/
│   ├── umbriel/config.toml         # compositor: warna, layout, keybind
│   └── waybar/config.jsonc         # module umbriel/workspaces + umbriel/window
```

Style Waybar memakai [`config/waybar/style.css`](../config/waybar/style.css) yang sama dengan varian MangoWC — selector `#workspaces button`, `#window`, separator `│` pendek di tengah, opacity 1.

## Pasang

Umbriel belum ada di repo official Arch. Pasang dari AUR:

```bash
paru -S umbriel xdg-desktop-portal-umbriel   # opsional: noctalia
cd mango-dotfiles
chmod +x umbriel/install-umbriel.sh
./umbriel/install-umbriel.sh
```

Script ini **tidak** menimpa `~/.config/mango/config.conf`, jadi kamu bisa bolak-balik:

```bash
./umbriel/install-umbriel.sh   # ke Umbriel
./install.sh                   # balik ke MangoWC
```

## Cek dulu sebelum pakai

```bash
umbriel outputs          # lihat nama output (default config pakai DP-1)
umbriel config validate  # harus bersih
```

Ganti `DP-1` di `[output.DP-1]` kalau monitor kamu nama beda (mis. `eDP-1`).

## Perbedaan dari varian Mango

| Aspek | MangoWC | Umbriel |
|---|---|---|
| Format config | `bind=MOD,key,action` | TOML `[keybinds]` → `"Mod+T" = "spawn foot"` |
| Module Waybar | `mango/workspaces`, `mango/window` | `umbriel/workspaces`, `umbriel/window` |
| Reload | `Super+R` / `mmsg dispatch reload_config` | `Mod+Ctrl+R` / `umbriel msg config-reload` |
| Layout | `tile` | `dwindle` (ganti ke `scrolling` untuk layout khas Umbriel) |
| Emoji picker | `Super+.` | `Mod+.` (default Umbriel `Mod+Period` = consume-right, di-shift ke `Mod+Shift+Period`) |

## Keybind penting

| Key | Aksi |
|---|---|
| `Mod` | Launcher Noctalia (butuh `noctalia`) |
| `Mod+Slash` | Fuzzel (launcher alternatif) |
| `Mod+Return` / `Mod+T` | foot |
| `Mod+Q` | Tutup window |
| `Mod+Escape` | Quit session |
| `Mod+.` | Emoji picker (rofimoji → fuzzel → clipboard) |
| `Mod+Shift+.` | Consume window ke kanan |
| `Mod+1..9` | Pindah workspace |
| `Mod+Shift+1..9` | Pindah window ke workspace |
| `Mod+Shift+Space` / `Mod+Space` | Scratchpad |
| `Mod+S` / `Mod+Alt+S` / `Mod+Ctrl+S` | Screenshot (grim / window / area) |
| `Mod+Alt+V` | Rekam layar |
| `Mod+X` | Power menu |
| `Mod+O` | Overview |
| `Mod+Ctrl+R` | Reload config |
| `Mod+Shift+Slash` | Edit config.toml |

Keybind audio memakai `vol-osd`, media pakai `playerctl`, dan screenshot memakai `shot` — semuanya script dari repo ini.

## Catatan

- `umbriel/workspaces` butuh Waybar dengan dukungan Umbriel (Waybar 0.16.0+ sudah punya module ini).
- `enable-bar-scroll = true` membuat scroll di bar pindah workspace.
- Blur tetap aktif dengan radius 3 (flat, tanpa glow), shadow dimatikan, `corner_radius = 0`.
- Wallpaper tetap `~/wallpaper/orange.png` lewat `swaybg.service`.
- `mod_key` default: Super di session native, Alt kalau Umbriel jalan nested.
- Validasi bisa juga pakai: `umbriel config validate --json | jq '.diagnostics'`.
