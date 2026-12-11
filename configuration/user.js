/* user.js
 * https://github.com/rafaelmardojai/firefox-gnome-theme/
 */

// Enable customChrome.css
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Set UI density to normal
user_pref("browser.uidensity", 0);

// Enable SVG context-propertes
user_pref("svg.context-properties.content.enabled", true);

// Disable private window dark theme
user_pref("browser.theme.dark-private-windows", false);

// Enable rounded bottom window corners
user_pref("widget.gtk.rounded-bottom-corners.enabled", true);


// One-line fork: no animations, they lag on some systems.
// Menus and panels open without sliding in. Set to 1 to get it back.
user_pref("ui.panelAnimations", 0);
// Tabs open and close without animating. Set to true to get it back.
user_pref("toolkit.cosmeticAnimations.enabled", false);
