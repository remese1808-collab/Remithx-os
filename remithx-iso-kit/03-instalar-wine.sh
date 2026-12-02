#!/usr/bin/env bash
# Instala Wine (compatibilidad con apps/juegos de Windows) usando el repositorio
# oficial de WineHQ, para mejor compatibilidad que la versión de los repos de Ubuntu.
set -e

echo ">> Habilitando arquitectura de 32 bits (muchos programas de Windows la necesitan)..."
sudo dpkg --add-architecture i386

echo ">> Agregando la llave y el repositorio oficial de WineHQ..."
sudo mkdir -pm755 /etc/apt/keyrings
sudo curl -fsSL -o /etc/apt/keyrings/winehq-archive.key https://dl.winehq.org/wine-builds/winehq.key
UBU_CODENAME=$(lsb_release -cs)
sudo curl -fsSL -o /etc/apt/sources.list.d/winehq.sources \
  "https://dl.winehq.org/wine-builds/ubuntu/dists/${UBU_CODENAME}/winehq-${UBU_CODENAME}.sources"

echo ">> Instalando Wine estable..."
sudo apt update
sudo apt install -y --install-recommends winehq-stable winetricks

echo ">> Listo. Para instalar un .exe: 'wine /ruta/al/instalador.exe'"
echo ">> Para configurar fuentes/DirectX/.NET comunes: 'winetricks' (interfaz gráfica)"
echo ">> Opcional: instalar Proton-GE en vez de Wine puro da mejor compatibilidad con"
echo "   juegos — se agrega como 'runner' en Steam o Lutris, si los instalas luego."
