# Firefox one-line

Firefox's own look, with the tabs on the same line as the URL bar.

```
[ ← → ⟳ | URL bar | ⋯ ☰ ][ tab | tab | tab | +        – □ × ]
```

The navigation buttons and URL bar take the left part of the row, the tabs take the rest, and the window controls stay at the far end. The layout idea comes from [Cascade](https://github.com/andreasgrafen/cascade). It switches back to Firefox's normal two rows with vertical tabs and in windows narrower than 1000px.

Also included, each in `includes/tweaks.css` so you can delete any of them:
- No bookmark star or reader view button in the URL bar (Ctrl+D and Ctrl+Alt+R still work).
- No search engine selector, engine buttons under the results, or "go" arrow in the URL bar. Typing a keyword such as `@wikipedia` still picks an engine.
- No animations: menus open at once and tabs open and close without animating (`ui.panelAnimations` and `toolkit.cosmeticAnimations.enabled` in `user.js`).

The GNOME-styled version of this theme is kept on the [`gnome` branch](https://github.com/kderef/firefox-css-gnome-one-line/tree/gnome).

## Install

This repository is meant to be cloned as the `chrome` folder of your Firefox profile. `about:support` shows the profile under "Profile Folder".

```sh
cd ~/.mozilla/firefox/abcd1234.default-release   # your profile folder
mv chrome chrome.old                              # if you already have one
git clone https://github.com/kderef/firefox-css-gnome-one-line.git chrome
cat chrome/user.js >> user.js
```

The last line adds the prefs from `user.js` to your profile. The only one required is `toolkit.legacyUserProfileCustomizations.stylesheets`, so you can also set that one in `about:config` instead. Restart Firefox afterwards.

To update, run `git pull` inside `chrome` and restart Firefox.

### Coming from the GNOME version

Your old `chrome` folder held the GNOME theme. Moving it aside as above removes it. If you had a `userContent.css` with your own changes in it, copy that file into the new `chrome` folder.

## Settings

Put these in `customChrome.css` inside the `chrome` folder. Git ignores that file, so `git pull` never touches it:

```css
:root {
	--one-line-navbar-width: 35vw !important;          /* width of the URL bar part */
	--one-line-navbar-width-focused: 50vw !important;  /* grow the URL bar while typing */
}
```

To go back to two rows without uninstalling, create the boolean pref `oneLine.disabled` in `about:config` and set it to `true`.

## Uninstall

Delete the `chrome` folder from your profile, and remove the lines this theme added to your profile's `user.js`.
