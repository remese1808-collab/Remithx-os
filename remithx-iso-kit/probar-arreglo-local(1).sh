#!/bin/bash
set -e

echo "=== PASO 1: Instalando herramientas ==="
sudo apt-get update
sudo apt-get install -y \
  live-build ubuntu-keyring squashfs-tools xorriso \
  isolinux syslinux-efi grub-pc-bin grub-efi-amd64-bin \
  mtools dosfstools git equivs

echo "=== PASO 2: Aplicando el arreglo del tema de arranque, en esta maquina ==="
WORKDIR="$(mktemp -d)"
cd "$WORKDIR"

cat > gfxboot-theme-ubuntu.equivs << 'EOF'
Package: gfxboot-theme-ubuntu
Version: 999
Architecture: all
Maintainer: REMITHX OS <build@remithx.local>
Description: Reemplazo vacio
EOF
equivs-build gfxboot-theme-ubuntu.equivs
sudo dpkg -i gfxboot-theme-ubuntu_999_all.deb

cat > syslinux-themes-ubuntu-oneiric.equivs << 'EOF'
Package: syslinux-themes-ubuntu-oneiric
Version: 999
Architecture: all
Maintainer: REMITHX OS <build@remithx.local>
Description: Reemplazo vacio
EOF
equivs-build syslinux-themes-ubuntu-oneiric.equivs
sudo dpkg -i syslinux-themes-ubuntu-oneiric_999_all.deb

sudo mkdir -p /usr/share/gfxboot-theme-ubuntu
sudo tar -czf /usr/share/gfxboot-theme-ubuntu/bootlogo.tar.gz --files-from=/dev/null

sudo mkdir -p /usr/share/syslinux/themes/ubuntu-oneiric/isolinux-live
sudo mkdir -p /usr/share/syslinux/themes/ubuntu-oneiric/syslinux-live
echo "placeholder" | sudo tee /usr/share/syslinux/themes/ubuntu-oneiric/isolinux-live/splash.txt > /dev/null
echo "placeholder" | sudo tee /usr/share/syslinux/themes/ubuntu-oneiric/syslinux-live/splash.txt > /dev/null

cd /
rm -rf "$WORKDIR"

echo ""
echo "================ VERIFICACION ================"
echo "--- dpkg: quedaron instalados? ---"
dpkg -l | grep -E 'gfxboot-theme-ubuntu|syslinux-themes-ubuntu-oneiric' || echo "(( NO APARECEN -- esto seria el problema ))"
echo ""
echo "--- repitiendo el mismo apt-get install que usa la construccion ---"
sudo apt-get install -y gfxboot-theme-ubuntu syslinux-themes-ubuntu-oneiric
echo "================ SI LLEGAS AQUI, FUNCIONO ================"
