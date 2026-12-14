# JadeGlassPro · Tema Kvantum

Tema oscuro de vidrio translúcido con acento verde **Jade** para aplicaciones Qt/KDE
(Dolphin, Ark, Kate, qBittorrent…). Todos los controles tienen el **mismo estilo**:
borde fino de 1 px y esquinas redondeadas.

| Botones | Listas y campos | Menú contextual |
|---|---|---|
| ![Botones](screenshots/botones.png) | ![Entradas](screenshots/entradas.png) | ![Menú](screenshots/menu.png) |

---

## 1. Requisitos

Necesitas **Kvantum** instalado:

| Distribución | Comando |
|---|---|
| Arch / Manjaro | `sudo pacman -S kvantum` |
| Fedora | `sudo dnf install kvantum` |
| Ubuntu / Debian | `sudo apt install qt-style-kvantum` |
| openSUSE | `sudo zypper install kvantum-manager` |

## 2. Instalación (3 pasos)

```bash
git clone https://github.com/jhondeving/JadeGlassPro.git
cd JadeGlassPro
./install.sh
```

Cierra y vuelve a abrir tus aplicaciones. ¡Listo!

> **Sin terminal:** pulsa **Code → Download ZIP**, descomprime, abre **Kvantum Manager**,
> elige *Instalar/Actualizar tema*, selecciona la carpeta `JadeGlassPro` y luego
> *Cambiar/Eliminar tema → JadeGlassPro*.

### ¿No cambia el aspecto?

Las apps Qt deben usar Kvantum. Abre **qt6ct** (y **qt5ct**) y elige el estilo `kvantum`,
o añade a tu entorno:

```bash
QT_QPA_PLATFORMTHEME=qt6ct
```

En apps de KDE fuera de Plasma (Dolphin, Ark) añade en `~/.config/kdeglobals`:

```ini
[KDE]
widgetStyle=kvantum
```

## 3. Desenfoque (blur) y extras

El tema es translúcido. El desenfoque lo pone el **compositor**:

- **KDE Plasma:** funciona solo.
- **niri:** copia la regla de [`extras/niri/jadeglass-blur.kdl`](extras/niri/jadeglass-blur.kdl)
  en tu `~/.config/niri/config.kdl`.
- **Hyprland / otros:** activa el blur del compositor para las ventanas Qt.
- **Sidebar transparente en diálogos KDE (qt6ct):** copia [`extras/qt6ct/transparent-sidebar.qss`](extras/qt6ct/transparent-sidebar.qss) a `~/.config/qt6ct/qss/` y actívalo en `qt6ct`.
- **Estilo Jade a juego para GTK4 / Nautilus:** copia [`extras/gtk4/gtk.css`](extras/gtk4/gtk.css) a `~/.config/gtk-4.0/gtk.css`.
- **Selector automático de paleta (`jade-theme`):** copia [`extras/jade-theme`](extras/jade-theme) a `~/.local/bin/jade-theme` (`chmod +x`) para cambiar entre `jade`, `azul`, `morado`, `rojo`, `naranja` y `mono` en Kvantum, GTK3/4, niri, Kitty e iconos de una sola vez (vía terminal o menú `rofi`).

## 4. Complementos recomendados (opcional)

- Iconos: [Tela-circle-green](https://github.com/vinceliuice/Tela-circle-icon-theme)
- Cursor: [Bibata-Modern-Ice](https://github.com/ful1e5/Bibata_Cursor)
- GTK: [Colloid-Teal-Dark-Compact](https://github.com/vinceliuice/Colloid-gtk-theme)

## Desinstalar

```bash
./uninstall.sh
```

## ¿Quieres mejorarlo?

¡Las mejoras son bienvenidas! No hace falta ser programador:
- **¿Ves algo feo o roto?** Abre un [Issue](https://github.com/jhondeving/JadeGlassPro/issues)
  con una captura.
- **¿Tienes una mejora?** Lee [CONTRIBUTING.md](CONTRIBUTING.md).

## Licencia y créditos

[GPL-3.0](LICENSE). Puedes usarlo, modificarlo y compartirlo libremente, siempre que
mantengas esta misma licencia.

Basado en el motor y los temas de [Kvantum](https://github.com/tsujan/Kvantum) de **Tsu Jan**.
Adaptación JadeGlassPro por **Jhonny Huallpa** ([@jhondeving](https://github.com/jhondeving)).
