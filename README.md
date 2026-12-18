# Firefox one-line

Firefox's own look, with the tabs on the same line as the URL bar.

```
[ ← → ⟳ | URL bar | ⋯ ☰ ][ tab | tab | tab | +        – □ × ]
```

The navigation buttons and URL bar take the left part of the row, the tabs take the rest, and the window controls stay at the far end. The layout idea comes from [Cascade](https://github.com/andreasgrafen/cascade). It switches back to Firefox's normal two rows with vertical tabs and in windows narrower than 1000px.

Also included, each in `chrome/includes/tweaks.css` so you can delete any of them:
- No bookmark star or reader view button in the URL bar (Ctrl+D and Ctrl+Alt+R still work).
- No search engine selector, engine buttons under the results, or "go" arrow in the URL bar. Typing a keyword such as `@wikipedia` still picks an engine.
- No animations: menus open at once and tabs open and close without animating (`ui.panelAnimations` and `toolkit.cosmeticAnimations.enabled` in `user.js`).

The GNOME-styled version of this theme is kept on the [`gnome` branch](https://github.com/kderef/firefox-css-gnome-one-line/tree/gnome).

## Install

```sh
git clone https://github.com/kderef/firefox-css-gnome-one-line.git
cd firefox-css-gnome-one-line
./scripts/install.sh
```

This finds your Firefox profiles (normal, Flatpak and Snap) and copies `chrome/` and the prefs from `user.js` into each one. An existing `userChrome.css` is moved aside as `userChrome.css.bak-*`. If the script can't find your profile, pass its folder, which `about:support` shows under "Profile Folder":

```sh
./scripts/install.sh ~/.mozilla/firefox/abcd1234.default-release
```

Restart Firefox afterwards. To update, `git pull` and run the script again.

### Manual install

1. Copy the contents of `chrome/` into the `chrome` folder of your profile (create it if needed).
2. In `about:config`, set `toolkit.legacyUserProfileCustomizations.stylesheets` to `true`, and the other prefs in `user.js` if you want them.
3. Restart Firefox.

### Coming from the GNOME version

The script replaces the GNOME theme's `userChrome.css` and removes its import from `userContent.css`. You can then delete the `chrome/firefox-gnome-theme` folder in your profile.

## Settings

Put these in `chrome/customChrome.css` in your profile, which the install script never overwrites:

```css
:root {
	--one-line-navbar-width: 35vw !important;          /* width of the URL bar part */
	--one-line-navbar-width-focused: 50vw !important;  /* grow the URL bar while typing */
}
```

To go back to two rows without uninstalling, create the boolean pref `oneLine.disabled` in `about:config` and set it to `true`.

## Uninstall

Delete `userChrome.css`, `customChrome.css` and `includes/` from your profile's `chrome` folder, and remove the lines this theme added to `user.js`.
