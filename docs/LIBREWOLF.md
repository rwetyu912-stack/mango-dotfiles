# LibreWolf — preset oprek (user.js + chrome.css)

Dua file di profil LibreWolf aktif
(`~/.config/librewolf/librewolf/<profil>.default-release/`):

## `user.js` — performa + privasi seimbang

Override di atas default LibreWolf, bukan menggantinya:

- **CSS kustom aktif**: `toolkit.legacyUserProfileCustomizations.stylesheets`
  + UI compact (muat gaya suckless 24px bar)
- **Tema dipaksa dark**: `browser.theme.color_scheme=2` + tema bawaan
  compact dark — jangan ikut deteksi sistem yang bisa ke-flip light
- **Performa**: cache RAM 256MB / disk 512MB, buffer media 64MB, sesi
  disimpan lebih jarang, akselerasi lapisan dipaksa. `gfx.webrender.all`
  sengaja **tidak** dipaksa — aman buat AMD Oland (GCN1) + Wayland.
- **Privasi seimbang**: resist-fingerprinting tetap ON, tapi letterboxing
  OFF (halaman full, nggak ada garis putih); cookie pihak ketiga diblokir
  di level tracker (bukan semua); HTTPS-only ON; prefetch, formfill,
  akun Mozilla, Safe Browsing Google, dan telemetri OFF.
- **Wayland**: file picker & location pakai xdg-desktop-portal.

## `chrome/userChrome.css` — flat hujan

UI browser disamain palet `docs/THEME.md` (`hujan.png`):
bg `#05142A`, panel `#142F4A`, teks `#E7DAAC`, aksen `#648D94`, hover
`#1D3244`, muted `#A2AC97`. Fluid: rounded tipis 4px + fade 120ms
(pengecualian dari kotak desktop), tanpa shadow/glow. Tab aktif biru
hujan `#1D3244` dengan garis aksen 2px di atas (bukan abu default).

## Menerapkan

1. File sudah dipasang `install.sh` (cari profil pertama di `profiles.ini`).
2. **Restart LibreWolf** — `user.js` dan `chrome.css` hanya dibaca saat start.
3. Ubah preset lewat repo (`config/librewolf/…`) lalu `./install.sh` lagi,
   jangan edit langsung di profil (nanti ketimpa).

Ganti wallpaper pakai `set-wallpaper`? Warna browser **tidak** ikut berubah
otomatis — samakan manual: edit variabel `--lw-*` di `userChrome.css`
dengan palet baru dari `~/.config/mango-theme/palette.conf`.
