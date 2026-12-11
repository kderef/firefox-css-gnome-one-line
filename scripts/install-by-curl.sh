#!/usr/bin/env bash

VERSION=$(curl --silent "https://api.github.com/repos/kderef/firefox-css-gnome-one-line/releases/latest" | grep tag_name | cut -d'"' -f4)
# No release yet: install the main branch
VERSION=${VERSION:-main}
FILENAME=firefox-gnome-theme-$VERSION.tar.gz

(

cd $(mktemp -d) || exit 1
mkdir firefox-gnome-theme
cd firefox-gnome-theme

curl -LJo $FILENAME https://github.com/kderef/firefox-css-gnome-one-line/tarball/$VERSION

tar -xzf $FILENAME --strip-components=1

chmod +x scripts/auto-install.sh

./scripts/auto-install.sh

)
