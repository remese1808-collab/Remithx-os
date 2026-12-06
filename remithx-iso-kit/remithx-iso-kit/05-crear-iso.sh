#!/usr/bin/env bash
# Empaqueta el Ubuntu ya configurado (con 01, 02, 03 y 04 aplicados) como una
# ISO booteable, usando live-build. Correr en la MISMA máquina que ya tiene
# todo instalado y funcionando — esto clona ese sistema a un instalador.
set -e

echo ">> Instalando las herramientas para construir la ISO..."
sudo apt update
sudo apt install -y live-build squashfs-tools xorriso isolinux syslinux-efi grub-pc-bin grub-efi-amd64-bin mtools

WORKDIR="$HOME/remithx-iso-build"
mkdir -p "$WORKDIR"
cd "$WORKDIR"

echo ">> Preparando la configuración base de live-build (Ubuntu/Debian live)..."
lb config \
  --distribution "$(lsb_release -cs)" \
  --archive-areas "main restricted universe multiverse" \
  --binary-images iso-hybrid \
  --iso-application "REMITHX OS" \
  --iso-publisher "Remit José Medrano Serpa" \
  --iso-volume "REMITHX_OS"

echo ">> Copiando tu sistema ya configurado (con Waydroid, Wine y el kiosco REMITHX)"
echo "   dentro del 'chroot' que se va a empaquetar..."
mkdir -p config/includes.chroot/opt/remithx-os
cp "$(dirname "$0")/remithx-os-demo.html" config/includes.chroot/opt/remithx-os/index.html
mkdir -p config/includes.chroot/etc/skel/.config/autostart
cp ~/.config/autostart/remithx-os.desktop config/includes.chroot/etc/skel/.config/autostart/ 2>/dev/null || true

echo ">> Paquetes a incluir en la ISO (toma 01-paquetes.txt y agrega Waydroid/Wine)..."
mkdir -p config/package-lists
grep -v '^#' "$(dirname "$0")/01-paquetes.txt" > config/package-lists/remithx.list.chroot
echo "waydroid"        >> config/package-lists/remithx.list.chroot
echo "winehq-stable"   >> config/package-lists/remithx.list.chroot

echo ">> Construyendo la ISO (esto puede tardar 20-60 minutos según tu internet y disco)..."
sudo lb build

echo ">> Listo. El archivo .iso debería quedar en: ${WORKDIR}"
ls -la *.iso 2>/dev/null || echo "   (revisa la salida de 'lb build' arriba si no aparece)"

echo
echo ">> Para grabarlo en una USB booteable: abre Rufus (en Windows) o Balena Etcher,"
echo "   selecciona esta .iso y tu memoria USB, y dale 'Grabar'."
