#!/usr/bin/env bash
# Instala el tema JadeGlassPro para Kvantum en tu usuario.
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.config/Kvantum"

if ! command -v kvantummanager >/dev/null 2>&1; then
    echo "⚠  Kvantum no está instalado. Instálalo primero (ver README)."
    exit 1
fi

mkdir -p "$DEST"
cp -r "$DIR/JadeGlassPro" "$DEST/"
echo "✓ Tema copiado en $DEST/JadeGlassPro"

read -rp "¿Activar JadeGlassPro ahora? [S/n] " r
if [[ ! "$r" =~ ^[nN]$ ]]; then
    kvantummanager --set JadeGlassPro >/dev/null 2>&1 \
        || printf '[General]\ntheme=JadeGlassPro\n' > "$DEST/kvantum.kvconfig"
    echo "✓ Tema activado. Cierra y vuelve a abrir tus aplicaciones."
fi
