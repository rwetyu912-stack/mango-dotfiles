// LibreWolf — preset oprek: performa + hardening seimbang
// Override di atas default LibreWolf. Pasangan: chrome/userChrome.css (flat hujan).

// ===== Tampilan & custom CSS =====
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true); // aktifkan userChrome.css
user_pref("browser.uidensity", 1); // compact — muat gaya suckless
user_pref("browser.theme.color_scheme", 2); // paksa website appearance = Dark (jangan ikut sistem)
user_pref("extensions.activeThemeID", "firefox-compact-dark@mozilla.org"); // tema Dark bawaan
user_pref("browser.aboutwelcome.enabled", false); // tanpa tur sambutan

// ===== Performa =====
user_pref("browser.cache.memory.capacity", 262144); // cache RAM 256MB (mesin 7.7GB)
user_pref("browser.cache.disk.capacity", 524288);   // cache disk 512MB
user_pref("media.memory_cache_max_size", 65536);    // buffer media 64MB
user_pref("browser.sessionstore.interval", 30000);  // sesi disimpan lebih jarang (irit SSD)
user_pref("gfx.canvas.accelerated", true);
user_pref("layers.acceleration.force-enabled", true);
user_pref("gfx.webrender.software", false);
user_pref("general.smoothScroll", true);
// Catatan: gfx.webrender.all sengaja tidak dipaksa — aman buat AMD Oland (GCN1).

// ===== Privasi seimbang (inti LibreWolf tetap, yang bikin situs rusak dikendurin) =====
user_pref("privacy.resistFingerprinting", true);
user_pref("privacy.resistFingerprinting.letterboxing", false); // tanpa letterbox (layar penuh)
user_pref("network.cookie.cookieBehavior", 1); // blokir tracker pihak ketiga (bukan semua)
user_pref("dom.security.https_only_mode", true);
user_pref("network.http.referer.XOriginPolicy", 2); // referrer hanya same-host
user_pref("network.predictor.enabled", false); // tanpa prefetch spekulatif
user_pref("browser.formfill.enable", false);
user_pref("keyword.enabled", false); // bukan URL = dicari, bukan ditebak
user_pref("identity.fxaccounts.enabled", false); // tanpa akun Mozilla
user_pref("browser.safebrowsing.malware.enabled", false);
user_pref("browser.safebrowsing.phishing.enabled", false); // tanpa kirim URL ke Google
user_pref("toolkit.telemetry.enabled", false);
user_pref("datareporting.policy.dataSubmissionEnabled", false);

// ===== Wayland / sistem =====
user_pref("widget.use-xdg-desktop-portal.file-picker", 1); // file picker portal Wayland
user_pref("widget.use-xdg-desktop-portal.location", 1);

// ===== Homepage =====
user_pref("browser.startup.homepage", "about:home");
