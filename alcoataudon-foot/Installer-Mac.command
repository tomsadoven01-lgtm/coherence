#!/bin/bash
# Crée l'application « AL Coataudon Foot » (avec l'icône du club) sur le bureau macOS.
set -e
cd "$(dirname "$0")"
DEST="$HOME/Library/Application Support/AL Coataudon Foot"
APP="$HOME/Desktop/AL Coataudon Foot.app"

mkdir -p "$DEST"
cp index.html "$DEST/"
cp -R icone "$DEST/"
[ -d images ] && cp -R images "$DEST/"

rm -rf "$APP"
osacompile -o "$APP" -e "do shell script \"open \" & quoted form of \"$DEST/index.html\""
cp icone/alc.icns "$APP/Contents/Resources/applet.icns"
touch "$APP"

echo "L'icône « AL Coataudon Foot » a été ajoutée sur votre bureau."
open "$DEST/index.html"
