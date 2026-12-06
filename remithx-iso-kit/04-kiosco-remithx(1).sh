#!/usr/bin/env bash
# Hace que REMITHX OS sea lo primero (y único) que se ve al encender el equipo,
# en vez del escritorio normal de Ubuntu/Xfce. Ejecutar como el usuario normal
# (no root), después de haber corrido 01, 02 y 03.
set -e

APP_DIR="/opt/remithx-os"
HTML_SRC="$(dirname "$0")/remithx-os-demo.html"

echo ">> Copiando la interfaz REMITHX OS a ${APP_DIR}..."
sudo mkdir -p "${APP_DIR}"
sudo cp "${HTML_SRC}" "${APP_DIR}/index.html"

echo ">> Creando el lanzador en modo kiosco (pantalla completa, sin barra de Chromium)..."
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/remithx-os.desktop << INNER
[Desktop Entry]
Type=Application
Name=REMITHX OS
Exec=chromium-browser --kiosk --app=file://${APP_DIR}/index.html --no-first-run --disable-session-crashed-bubble
X-GNOME-Autostart-enabled=true
INNER

echo ">> Ocultando el panel de Xfce (REMITHX OS ya trae su propia barra de tareas)..."
xfconf-query -c xfce4-panel -p /panels -t int -s 0 2>/dev/null || true

echo ">> Listo. Cierra sesión y vuelve a entrar (o reinicia) para ver REMITHX OS a"
echo "   pantalla completa como escritorio principal."
echo ">> Para volver al escritorio normal de Xfce en cualquier momento: Alt+F4 sobre"
echo "   la ventana de Chromium, o borra ~/.config/autostart/remithx-os.desktop"
