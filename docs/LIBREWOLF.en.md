# LibreWolf — tinkering preset (user.js + chrome.css)

Two files in the active LibreWolf profile
(`~/.config/librewolf/librewolf/<profile>.default-release/`):

## `user.js` — performance + balanced privacy

Overrides on top of LibreWolf defaults, not replacing them:

- **Custom CSS on**: `toolkit.legacyUserProfileCustomizations.stylesheets`
  + compact UI (fits the suckless 24px bar style)
- **Forced dark theme**: `browser.theme.color_scheme=2` + built-in compact
  dark theme — never follow system detection that can flip to light
- **Performance**: 256MB RAM / 512MB disk cache, 64MB media buffer, less
  frequent session writes, forced layer acceleration. `gfx.webrender.all`
  is deliberately **not** forced — safe for the AMD Oland (GCN1) + Wayland.
- **Balanced privacy**: resist-fingerprinting stays ON, but letterboxing is
  OFF (full-page rendering, no white bars); third-party cookies blocked at
  tracker level (not all); HTTPS-only ON; prefetch, formfill, Mozilla
  accounts, Google Safe Browsing, and telemetry OFF.
- **Wayland**: file picker & location via xdg-desktop-portal.

## `chrome/userChrome.css` — flat hujan

Browser UI matched to the `docs/THEME.md` palette (`hujan.png`):
bg `#05142A`, panel `#142F4A`, text `#E7DAAC`, accent `#648D94`, hover
`#1D3244`, muted `#A2AC97`. Fluid: thin 4px rounding + 120ms fades
(exception to the square desktop rule), no shadow/glow. The active tab
uses hujan blue `#1D3244` with a 2px accent top line (not default grey).

## Applying

1. Files are installed by `install.sh` (first profile in `profiles.ini`).
2. **Restart LibreWolf** — `user.js` and `chrome.css` are only read at start.
3. Change the preset via the repo (`config/librewolf/…`) then `./install.sh`
   again; don't edit the profile copy directly (it'll be overwritten).

Switching wallpaper with `set-wallpaper`? Browser colors do **not** follow
automatically — sync manually: edit the `--lw-*` variables in
`userChrome.css` with the new palette from
`~/.config/mango-theme/palette.conf`.
