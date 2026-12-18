// Firefox one-line: preferences
// https://github.com/kderef/firefox-css-gnome-one-line

// Load userChrome.css (required)
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// No animations, they lag on some systems.
// Menus and panels open without sliding in. Set to 1 to get it back.
user_pref("ui.panelAnimations", 0);
// Tabs open and close without animating. Set to true to get it back.
user_pref("toolkit.cosmeticAnimations.enabled", false);
