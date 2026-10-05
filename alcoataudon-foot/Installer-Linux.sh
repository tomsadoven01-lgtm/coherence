#!/bin/bash
# Crée le lanceur « AL Coataudon Foot » (avec l'icône du club) sur le bureau Linux.
set -e
cd "$(dirname "$0")"
DEST="$HOME/.local/share/al-coataudon-foot"
DESK="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"

mkdir -p "$DEST" "$DESK"
cp index.html "$DEST/"
cp -R icone "$DEST/"
[ -d images ] && cp -R images "$DEST/"

LAUNCHER="$DESK/al-coataudon-foot.desktop"
cat > "$LAUNCHER" <<EOF
[Desktop Entry]
Type=Application
Name=AL Coataudon Foot
Comment=Tango & Noir depuis 1966
Exec=xdg-open "$DEST/index.html"
Icon=$DEST/icone/alc.png
Terminal=false
EOF
chmod +x "$LAUNCHER"
gio set "$LAUNCHER" metadata::trusted true 2>/dev/null || true

echo "L'icône « AL Coataudon Foot » a été ajoutée sur votre bureau."
xdg-open "$DEST/index.html" >/dev/null 2>&1 &
