#!/usr/bin/env bash
# Install Firefox one-line into every Firefox profile found, or into the
# profile folders given as arguments:
#   ./scripts/install.sh
#   ./scripts/install.sh ~/.mozilla/firefox/abcd1234.default-release
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"

find_profiles() {
	local base ini path rel
	for base in \
		"$HOME/.mozilla/firefox" \
		"${XDG_CONFIG_HOME:-$HOME/.config}/mozilla/firefox" \
		"$HOME/.var/app/org.mozilla.firefox/.mozilla/firefox" \
		"$HOME/.var/app/org.mozilla.firefox/config/mozilla/firefox" \
		"$HOME/snap/firefox/common/.mozilla/firefox" \
		"$HOME/Library/Application Support/Firefox"; do
		ini="$base/profiles.ini"
		[ -f "$ini" ] || continue
		rel=1
		while IFS='=' read -r key value; do
			case "$key" in
				IsRelative) rel="$value" ;;
				Path)
					if [ "$rel" = 1 ]; then path="$base/$value"; else path="$value"; fi
					[ -d "$path" ] && echo "$path"
					rel=1 ;;
			esac
		done < <(tr -d '\r' < "$ini")
	done
}

install_into() {
	local profile="$1" chrome="$1/chrome"
	echo "Installing into $profile"
	mkdir -p "$chrome"

	# Keep a userChrome.css that isn't ours (an older theme, say)
	if [ -f "$chrome/userChrome.css" ] && ! grep -q "Firefox one-line" "$chrome/userChrome.css"; then
		mv "$chrome/userChrome.css" "$chrome/userChrome.css.bak-$(date +%Y%m%d%H%M%S)"
		echo "  Moved your old userChrome.css aside (userChrome.css.bak-*)"
	fi
	cp "$REPO/chrome/userChrome.css" "$chrome/userChrome.css"
	rm -rf "$chrome/includes"
	cp -R "$REPO/chrome/includes" "$chrome/includes"
	[ -e "$chrome/customChrome.css" ] || : > "$chrome/customChrome.css"

	# Undo the GNOME version's restyling of Firefox pages (about:newtab etc.)
	if [ -f "$chrome/userContent.css" ] && grep -q 'firefox-gnome-theme' "$chrome/userContent.css"; then
		grep -v 'firefox-gnome-theme' "$chrome/userContent.css" > "$chrome/userContent.css.tmp" || true
		mv "$chrome/userContent.css.tmp" "$chrome/userContent.css"
		echo "  Removed the GNOME theme import from userContent.css"
	fi

	# Add our prefs to user.js, replacing older values of the same prefs
	local userjs="$profile/user.js" pref
	touch "$userjs"
	while read -r line; do
		pref="$(echo "$line" | cut -d'"' -f2)"
		grep -v "\"$pref\"" "$userjs" > "$userjs.tmp" || true
		mv "$userjs.tmp" "$userjs"
		echo "$line" >> "$userjs"
	done < <(grep '^user_pref' "$REPO/user.js")
}

if [ "$#" -gt 0 ]; then
	profiles=("$@")
else
	mapfile -t profiles < <(find_profiles | sort -u)
fi

if [ "${#profiles[@]}" -eq 0 ]; then
	echo "No Firefox profile found. Pass the profile folder: ./scripts/install.sh <folder>" >&2
	echo "(about:support shows it under \"Profile Folder\".)" >&2
	exit 1
fi

for p in "${profiles[@]}"; do install_into "$p"; done
echo "Done. Restart Firefox."
