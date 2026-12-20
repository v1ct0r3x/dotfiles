/****************************************************************************
 * Betterfox                                                                *
 * "Ad meliora"                                                             *
 * version: 152                                                             *
 * url: https://github.com/yokoffing/Betterfox                              *
 ****************************************************************************/

/****************************************************************************
 * SECTION: FASTFOX                                                         *
 ****************************************************************************/
/** GENERAL ***/
user_pref("gfx.content.skia-font-cache-size", 20);
user_pref("content.notify.interval", 100000);

/** GFX ***/
user_pref("gfx.canvas.accelerated.cache-size", 512);

/** JS ***/
user_pref("javascript.options.baselinejit.threshold", 50);

/** MEDIA CACHE ***/
user_pref("media.cache_readahead_limit", 3600);
user_pref("media.cache_resume_threshold", 1800);

/** IMAGE CACHE ***/
user_pref("image.mem.decode_bytes_at_a_time", 32768);

/** NETWORKING ***/
user_pref("network.buffer.cache.size", 65535);
user_pref("network.buffer.cache.count", 48);
user_pref("network.http.max-connections", 1800);
user_pref("network.http.max-persistent-connections-per-server", 10);
user_pref("network.http.max-urgent-start-excessive-connections-per-host", 5);
user_pref("network.http.request.max-start-delay", 5);
user_pref("network.dnsCacheExpiration", 3600);

/****************************************************************************
 * SECTION: SECUREFOX                                                       *
 ****************************************************************************/
/** TRACKING PROTECTION ***/
user_pref("browser.contentblocking.category", "strict");
user_pref("browser.download.start_downloads_in_tmp_dir", true);
user_pref("browser.uitour.enabled", false);
user_pref("privacy.globalprivacycontrol.enabled", true);

/** OCSP & CERTS / HPKP ***/
user_pref("security.OCSP.enabled", 0);
user_pref("privacy.antitracking.isolateContentScriptResources", true);
user_pref("security.csp.reporting.enabled", false);

/** SSL / TLS ***/
user_pref("security.ssl.treat_unsafe_negotiation_as_broken", true);
user_pref("browser.xul.error_pages.expert_bad_cert", true);
user_pref("security.tls.enable_0rtt_data", false);

/** DISK AVOIDANCE ***/
user_pref("browser.cache.disk.enable", false);
user_pref("browser.privatebrowsing.forceMediaMemoryCache", true);
user_pref("media.memory_cache_max_size", 65536);
user_pref("browser.sessionstore.interval", 60000);

/** SHUTDOWN & SANITIZING ***/
user_pref("privacy.history.custom", true);

/** SPECULATIVE LOADING ***/
user_pref("network.http.speculative-parallel-limit", 0);
user_pref("network.dns.disablePrefetch", true);
user_pref("network.dns.disablePrefetchFromHTTPS", true);
user_pref("browser.urlbar.speculativeConnect.enabled", false);
user_pref("browser.places.speculativeConnect.enabled", false);
user_pref("network.prefetch-next", false);

/** SEARCH / URL BAR ***/
user_pref("browser.urlbar.trimHttps", true);
user_pref("browser.urlbar.untrimOnUserInteraction.featureGate", true);
user_pref("browser.search.separatePrivateDefault.ui.enabled", true);
user_pref("browser.search.suggest.enabled", false);
user_pref("browser.urlbar.quicksuggest.enabled", false);
user_pref("browser.urlbar.groupLabels.enabled", false);
user_pref("browser.formfill.enable", false);
user_pref("network.IDN_show_punycode", true);

/** HTTPS-ONLY MODE ***/
user_pref("dom.security.https_only_mode", true);
user_pref("dom.security.https_only_mode_error_page_user_suggestions", true);

/** PASSWORDS ***/
user_pref("signon.formlessCapture.enabled", false);
user_pref("signon.privateBrowsingCapture.enabled", false);
user_pref("network.auth.subresource-http-auth-allow", 1);
user_pref("editor.truncate_user_pastes", false);

/** EXTENSIONS ***/
user_pref("extensions.enabledScopes", 5);

/** HEADERS / REFERERS ***/
user_pref("network.http.referer.XOriginTrimmingPolicy", 2);

/** CONTAINERS ***/
user_pref("privacy.userContext.ui.enabled", true);

/** VARIOUS ***/
user_pref("pdfjs.enableScripting", false);

/** SAFE BROWSING ***/
user_pref("browser.safebrowsing.downloads.remote.enabled", false);

/** MOZILLA ***/
user_pref("permissions.default.desktop-notification", 2);
user_pref("permissions.default.geo", 2);
user_pref("geo.provider.network.url", "https://beacondb.net/v1/geolocate");
user_pref("browser.search.update", false);
user_pref("permissions.manager.defaultsUrl", "");
user_pref("extensions.getAddons.cache.enabled", false);

/** TELEMETRY ***/
user_pref("datareporting.policy.dataSubmissionEnabled", false);
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("toolkit.telemetry.unified", false);
user_pref("toolkit.telemetry.enabled", false);
user_pref("toolkit.telemetry.server", "data:,");
user_pref("toolkit.telemetry.archive.enabled", false);
user_pref("toolkit.telemetry.newProfilePing.enabled", false);
user_pref("toolkit.telemetry.shutdownPingSender.enabled", false);
user_pref("toolkit.telemetry.updatePing.enabled", false);
user_pref("toolkit.telemetry.bhrPing.enabled", false);
user_pref("toolkit.telemetry.firstShutdownPing.enabled", false);
user_pref("toolkit.telemetry.coverage.opt-out", true);
user_pref("toolkit.coverage.opt-out", true);
user_pref("toolkit.coverage.endpoint.base", "");
user_pref("browser.newtabpage.activity-stream.feeds.telemetry", false);
user_pref("browser.newtabpage.activity-stream.telemetry", false);
user_pref("datareporting.usage.uploadEnabled", false);

/** EXPERIMENTS ***/
user_pref("app.shield.optoutstudies.enabled", false);
user_pref("app.normandy.enabled", false);
user_pref("app.normandy.api_url", "");

/** CRASH REPORTS ***/
user_pref("breakpad.reportURL", "");
user_pref("browser.tabs.crashReporting.sendReport", false);

/****************************************************************************
 * SECTION: PESKYFOX                                                        *
 ****************************************************************************/
/** MOZILLA UI ***/
user_pref("extensions.getAddons.showPane", false);
user_pref("extensions.htmlaboutaddons.recommendations.enabled", false);
user_pref("browser.discovery.enabled", false);
user_pref("browser.shell.checkDefaultBrowser", false);
user_pref(
  "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons",
  false,
);
user_pref(
  "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features",
  false,
);
user_pref("browser.preferences.moreFromMozilla", false);
user_pref("browser.aboutConfig.showWarning", false);
user_pref("browser.startup.homepage_override.mstone", "ignore");
user_pref("browser.aboutwelcome.enabled", false);
user_pref("browser.profiles.enabled", true);

/** THEME ADJUSTMENTS ***/
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
user_pref("browser.compactmode.show", true);
user_pref("browser.privateWindowSeparation.enabled", false); // WINDOWS

/** AI ***/
user_pref("browser.ai.control.default", "blocked");
user_pref("browser.ml.enable", false);
user_pref("browser.ml.chat.enabled", false);
user_pref("browser.ml.chat.menu", false);
user_pref("browser.tabs.groups.smart.enabled", false);
user_pref("browser.ml.linkPreview.enabled", false);

/** FULLSCREEN NOTICE ***/
user_pref("full-screen-api.transition-duration.enter", "0 0");
user_pref("full-screen-api.transition-duration.leave", "0 0");
user_pref("full-screen-api.warning.timeout", 0);

/** URL BAR ***/
user_pref("browser.urlbar.trending.featureGate", false);

/** NEW TAB PAGE ***/
user_pref("browser.newtabpage.activity-stream.default.sites", "");
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredCheckboxes", false);

/** DOWNLOADS ***/
user_pref("browser.download.manager.addToRecentDocs", false);

/** PDF ***/
user_pref("browser.download.open_pdf_attachments_inline", true);

/** TAB BEHAVIOR ***/
user_pref("browser.bookmarks.openInTabClosesMenu", false);
user_pref("findbar.highlightAll", true);

/****************************************************************************
 * SECTION: SMOOTHFOX                                                       *
 ****************************************************************************/
// visit https://github.com/yokoffing/Betterfox/blob/main/Smoothfox.js
// Enter your scrolling overrides below this line:

/****************************************************************************
 * PERSONAL OVERRIDES — ThinkPad Yoga 370 (i5-7300U / Intel HD 620 / 7.5 GiB)
 * Stack: Arch Linux · Wayland · Hyprland · Betterfox (v152+)
 ****************************************************************************/

/*** 1. CACHE & DISK ***/
// Keep disk cache enabled and intact across restarts (reduces RAM/network churn)
user_pref("browser.cache.disk.enable", true);
user_pref("browser.cache.disk.capacity", 358400); // ~350 MiB cap
user_pref("privacy.clearOnShutdown_v2.cache", false);

/*** 2. GRAPHICS & VIDEO (INTEL HD 620 / WAYLAND) ***/
// Keep Skia glyph cache balanced (Betterfox sets 20; 5 is stock default)
user_pref("gfx.content.skia-font-cache-size", 20);
// Restore stock canvas cache size (256 vs Betterfox's 512) to spare shared iGPU RAM
user_pref("gfx.canvas.accelerated.cache-size", 256);
// Required for modern VA-API video decoding
user_pref("media.rdd-process.enabled", true);
// Kaby Lake HD 620 lacks AV1 hardware decode — force VP9/H.264 instead
user_pref("media.av1.enabled", false);
// Uncomment ONLY if about:support reports VA-API blocked (enabled by default for Intel):
// user_pref("media.hardware-video-decoding.force-enabled", true);
// Disable UI cosmetic animations
user_pref("toolkit.cosmeticAnimations.enabled", false);

/*** 3. MEDIA BUFFERS ***/
// Trim Betterfox's aggressive readahead buffer to 2 min ahead / 1 min resume
user_pref("media.cache_readahead_limit", 120);
user_pref("media.cache_resume_threshold", 60);
// Trim Betterfox's 65536 (64 MB) in-memory media cache (use 32768 if streaming lags)
user_pref("media.memory_cache_max_size", 16384);

/*** 4. PROCESSES, THROTTLING & TAB UNLOADING ***/
// Keep site isolation enabled while trimming idle/same-origin process overhead
user_pref("fission.autostart", true);
user_pref("dom.ipc.processPrelaunch.fission.number", 1); // default: 3 spare processes
user_pref("dom.ipc.processCount.webIsolated", 2);        // default: 4 per single origin
// Ensure Linux tab unloading activates before heavy swap thrashing
user_pref("browser.tabs.unloadOnLowMemory", true);
user_pref("browser.tabs.min_inactive_duration_before_unload", 1200000); // 20 min (default: 10 min)
user_pref("browser.low_commit_space_threshold_percent", 15);           // default: 5% free RAM
user_pref("browser.tabs.fadeOutUnloadedTabs", true);                   // visually dim unloaded tabs
// Throttle background tabs and suppress idle parsing/autoplay
user_pref("dom.min_background_timeout_value", 10000); // 10s
user_pref("media.autoplay.default", 5);               // block autoplay audio/video
user_pref("reader.parse-on-load.enabled", false);
user_pref("accessibility.force_disabled", 1);
user_pref("browser.places.interactions.enabled", false);

/*** 5. NETWORK ***/
user_pref("network.http.max-connections", 900);
user_pref("network.predictor.enabled", false);

/*** 6. ZERO-COST PRIVACY & SECURITY ***/
// Enforce Strict ETP (note: toggle shield icon per-site if a login/player breaks)
user_pref("browser.contentblocking.category", "strict");
// Block location & notification prompt spam by default (allow per-site as needed)
user_pref("permissions.default.geo", 2);
user_pref("permissions.default.desktop-notification", 2);
// Disable saved form/search autocomplete history (matches Betterfox baseline)
user_pref("browser.formfill.enable", false);
// Prevent WebRTC from enumerating LAN / Docker / VM bridge IPs
user_pref("media.peerconnection.ice.default_address_only", true);
user_pref("media.peerconnection.ice.proxy_only_if_behind_proxy", true);
// HTTPS-Only mode without plaintext background fallback probes
user_pref("dom.security.https_only_mode", true);
user_pref("dom.security.https_only_mode_send_http_background_request", false);
// Enforce certificate pinning
user_pref("security.cert_pinning.enforcement_level", 2);
// Delete browsing history/downloads on shutdown while preserving cookies & disk cache
user_pref("privacy.sanitize.sanitizeOnShutdown", true);
user_pref("privacy.clearOnShutdown_v2.cookiesAndStorage", false);
user_pref("privacy.clearOnShutdown_v2.browsingHistoryAndDownloads", true);
user_pref("privacy.clearOnShutdown_v2.downloads", true); // [HIDDEN]
user_pref("privacy.clearOnShutdown_v2.formdata", true);
// Do not save extra session data (form content, scrollbars, POST data)
user_pref("browser.sessionstore.privacy_level", 2);

/*** 7. USERCHROME / DOTFILES & UI ***/
// Keep Catppuccin Mocha userChrome.css active
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
// Enable container tabs
user_pref("privacy.userContext.enabled", true);
// Disable Firefox Sync
user_pref("identity.fxaccounts.enabled", false);
// Minimal New Tab page & URL bar
user_pref("browser.firefox-view.feature-tour", '{"screen":"","complete":true}');
user_pref("browser.newtabpage.activity-stream.feeds.topsites", false);
user_pref("browser.newtabpage.activity-stream.showWeather", false);
user_pref("browser.newtabpage.activity-stream.hideLogo", true);
user_pref("browser.newtabpage.activity-stream.widgets.enabled", false);
user_pref("browser.urlbar.suggest.topsites", false);
// Ask whether to open or save new file types
user_pref("browser.download.always_ask_before_handling_new_types", true);
// Use vertical tabs
user_pref("sidebar.verticalTabs", true);
user_pref("sidebar.verticalTabs.dragToPinPromo.dismissed", true);

/****************************************************************************
 * END: BETTERFOX                                                           *
 ****************************************************************************/
