#!/usr/bin/env bash
# Instalador todo-en-uno de JadeGlassPro (Kvantum + extras opcionales).
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.config/Kvantum"

if ! command -v kvantummanager >/dev/null 2>&1; then
    echo "⚠  Kvantum no está instalado. Instálalo primero (ver README)."
    exit 1
fi

# 1. Tema Kvantum
mkdir -p "$DEST"
cp -r "$DIR/JadeGlassPro" "$DEST/"
echo "✓ Tema Kvantum copiado en $DEST/JadeGlassPro"

read -rp "¿Activar JadeGlassPro en Kvantum ahora? [S/n] " r
if [[ ! "$r" =~ ^[nN]$ ]]; then
    kvantummanager --set JadeGlassPro >/dev/null 2>&1 \
        || printf '[General]\ntheme=JadeGlassPro\n' > "$DEST/kvantum.kvconfig"
    echo "✓ Kvantum configurado."
fi

# 2. Sidebar transparente en qt6ct (diálogos KDE)
if [[ -f "$DIR/extras/qt6ct/transparent-sidebar.qss" ]]; then
    read -rp "¿Activar sidebar transparente en qt6ct (diálogos KDE)? [S/n] " r
    if [[ ! "$r" =~ ^[nN]$ ]]; then
        mkdir -p "$HOME/.config/qt6ct/qss"
        cp "$DIR/extras/qt6ct/transparent-sidebar.qss" "$HOME/.config/qt6ct/qss/"
        if [[ -f "$HOME/.config/qt6ct/qt6ct.conf" ]]; then
            sed -i "s|^stylesheets=.*|stylesheets=$HOME/.config/qt6ct/qss/transparent-sidebar.qss|" "$HOME/.config/qt6ct/qt6ct.conf"
        fi
        echo "✓ Sidebar transparente activado en qt6ct."
    fi
fi

# 3. Estilo Jade para GTK4 / Nautilus
if [[ -f "$DIR/extras/gtk4/gtk.css" ]]; then
    read -rp "¿Aplicar estilo Jade translúcido a GTK4 / Nautilus? [S/n] " r
    if [[ ! "$r" =~ ^[nN]$ ]]; then
        mkdir -p "$HOME/.config/gtk-4.0"
        [[ -f "$HOME/.config/gtk-4.0/gtk.css" ]] && cp -n "$HOME/.config/gtk-4.0/gtk.css" "$HOME/.config/gtk-4.0/gtk.css.bak"
        cp "$DIR/extras/gtk4/gtk.css" "$HOME/.config/gtk-4.0/gtk.css"
        command -v nautilus >/dev/null 2>&1 && nautilus -q 2>/dev/null || true
        echo "✓ GTK4 configurado (respaldo en gtk.css.bak si existía)."
    fi
fi

# 4. Selector automático jade-theme (10 paletas + Kitty + niri + iconos)
if [[ -f "$DIR/extras/jade-theme" ]]; then
    read -rp "¿Instalar selector 'jade-theme' (10 paletas + sincronización con Kitty/niri/GTK)? [S/n] " r
    if [[ ! "$r" =~ ^[nN]$ ]]; then
        mkdir -p "$HOME/.local/bin"
        cp "$DIR/extras/jade-theme" "$HOME/.local/bin/jade-theme"
        chmod +x "$HOME/.local/bin/jade-theme"
        echo "✓ Instalado en ~/.local/bin/jade-theme"
    fi
fi

# 5. Fondos de pantalla a juego (sin borrar los existentes)
if [[ -d "$DIR/wallpapers" ]]; then
    read -rp "¿Copiar los 10 fondos de pantalla a ~/Pictures/Wallpapers/jade-themes/? [S/n] " r
    if [[ ! "$r" =~ ^[nN]$ ]]; then
        mkdir -p "$HOME/Pictures/Wallpapers/jade-themes"
        cp -n "$DIR/wallpapers/"* "$HOME/Pictures/Wallpapers/jade-themes/"
        echo "✓ Fondos copiados en ~/Pictures/Wallpapers/jade-themes/"
    fi
fi

echo ""
echo "🎉 Instalación completada. Cierra y vuelve a abrir tus apps Qt/GTK."
echo "   Tip: ejecuta 'jade-theme' para cambiar entre las 10 paletas dark."
