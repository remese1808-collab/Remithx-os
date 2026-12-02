#!/usr/bin/env bash
# Instala Waydroid (compatibilidad con apps de Android) en Ubuntu.
# Requiere internet real y ejecutarse con sudo en un Ubuntu 24.04/26.04 recién instalado.
set -e

echo ">> Agregando el repositorio oficial de Waydroid..."
curl -s https://repo.waydro.id | sudo bash

echo ">> Instalando Waydroid..."
sudo apt update
sudo apt install -y waydroid

echo ">> Inicializando las imágenes de Android (esto descarga ~1 GB, tarda según tu internet)..."
sudo waydroid init

echo ">> Habilitando el servicio para que arranque junto al sistema..."
sudo systemctl enable --now waydroid-container

echo ">> Listo. Para probar: 'waydroid show-full-ui' abre el escritorio de Android."
echo ">> Para instalar una app .apk: 'waydroid app install /ruta/a/la/app.apk'"
echo ">> Nota: apps que usan verificación bancaria estricta o anti-trampas de juegos"
echo "   (SafetyNet/Play Integrity) pueden no funcionar — es una limitación de"
echo "   Waydroid en sí, no de este script."
