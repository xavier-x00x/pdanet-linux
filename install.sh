#!/bin/bash
# PdaNet+ Configurator Installer

APP_DIR="$HOME/.local/share/applications"
ICON_NAME="network-wireless"
SCRIPT_PATH=$(realpath pdanet.sh)

mkdir -p "$APP_DIR"

cat > "$APP_DIR/pdanet.desktop" <<EOF
[Desktop Entry]
Name=PdaNet+ WiFi Direct
Comment=Konfigurasi proxy untuk internet PdaNet+
Exec=$SCRIPT_PATH
Icon=$ICON_NAME
Terminal=false
Type=Application
Categories=Network;Utility;
Keywords=pdanet;wifi;proxy;internet;
EOF

chmod +x "$APP_DIR/pdanet.desktop"

echo "Instalasi selesai!"
echo "Anda sekarang bisa mencari 'PdaNet+ WiFi Direct' di Menu Aplikasi Linux Mint Anda."
