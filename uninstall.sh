#!/usr/bin/env bash
# Elimina JadeGlassPro y vuelve al tema por defecto de Kvantum.
set -e
DEST="$HOME/.config/Kvantum"
rm -rf "$DEST/JadeGlassPro"
if grep -q "theme=JadeGlassPro" "$DEST/kvantum.kvconfig" 2>/dev/null; then
    kvantummanager --set KvFlatDark >/dev/null 2>&1 \
        || printf '[General]\ntheme=Default\n' > "$DEST/kvantum.kvconfig"
fi
echo "✓ JadeGlassPro desinstalado."
