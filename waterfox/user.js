// userchrome.css usercontent.css activate
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Fill SVG Color
user_pref("svg.context-properties.content.enabled", true);

// CSS's `:has()` selector 
user_pref("layout.css.has-selector.enabled", true);

// Performance & Gmail speed optimizations
user_pref("dom.ipc.processPriorityManager.enabled", true);
user_pref("network.http.speculative-parallel-limit", 6);
user_pref("network.http.keep-alive.timeout", 300);
user_pref("network.dnsCacheEntries", 1000);
user_pref("network.dnsCacheExpiration", 3600);
user_pref("layers.acceleration.disabled", false);

// Keep real window focus tracking enabled & block Marionette from injecting test prefs
user_pref("focusmanager.testmode", false);
user_pref("remote.prefs.recommended", false);
