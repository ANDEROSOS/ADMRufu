#!/bin/bash
# ============================================
# INSTALADOR ADMRUFUS VPS PANEL
# @deffdrokchannel - Version Libre
# GitHub: https://github.com/ANDEROSOS/admrufus-vps
# ============================================

INSTALL_DIR="/etc/omux"
REPO_URL="https://raw.githubusercontent.com/ANDEROSOS/admrufus-vps/main"

# Colores
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
CYAN='\033[1;36m'
NC='\033[0m'

bar() { echo -e "${RED}════════════════════════════════════════════════════════════${NC}"; }

# Verificar root
if [[ $EUID -ne 0 ]]; then
    echo -e "${RED}Este script debe ejecutarse como root${NC}"
    echo -e "${YELLOW}Ejecuta: sudo bash install.sh${NC}"
    exit 1
fi

clear
bar
echo -e "        ${YELLOW}INSTALADOR ADMRUFUS VPS PANEL${NC}"
echo -e "        ${CYAN}@deffdrokchannel - Version Libre${NC}"
bar

echo -e "\n  ${CYAN}[1/5]${NC} Instalando dependencias..."
apt-get update -y &>/dev/null
apt-get install -y curl wget lsof net-tools openssl &>/dev/null
echo -e "  ${GREEN}[OK]${NC} Dependencias instaladas"

echo -e "\n  ${CYAN}[2/5]${NC} Creando directorios..."
mkdir -p "$INSTALL_DIR"
mkdir -p "$INSTALL_DIR/user"
mkdir -p "$INSTALL_DIR/tmp"
chmod 777 "$INSTALL_DIR/tmp"
echo -e "  ${GREEN}[OK]${NC} Directorio: $INSTALL_DIR"

echo -e "\n  ${CYAN}[3/5]${NC} Descargando archivos..."

archivos="menu module.sh user.sh services.sh extras.sh config.sh cleanup.sh"
for archivo in $archivos; do
    echo -ne "  Descargando $archivo... "
    if curl -sL "$REPO_URL/panel/$archivo" -o "$INSTALL_DIR/$archivo"; then
        chmod +x "$INSTALL_DIR/$archivo"
        echo -e "${GREEN}[OK]${NC}"
    else
        echo -e "${RED}[ERROR]${NC}"
    fi
done

# Descargar badvpn-udpgw
echo -ne "  Descargando badvpn-udpgw... "
curl -sL "$REPO_URL/bin/badvpn-udpgw" -o "$INSTALL_DIR/badvpn-udpgw" && chmod +x "$INSTALL_DIR/badvpn-udpgw"
echo -e "${GREEN}[OK]${NC}"

echo -e "\n  ${CYAN}[4/5]${NC} Configurando permisos..."
chmod +x "$INSTALL_DIR/"*.sh 2>/dev/null
chmod +x "$INSTALL_DIR/menu" 2>/dev/null
echo -e "  ${GREEN}[OK]${NC} Permisos configurados"

echo -e "\n  ${CYAN}[5/5]${NC} Creando comandos del sistema..."
ln -sf "$INSTALL_DIR/menu" /usr/bin/menu 2>/dev/null
ln -sf "$INSTALL_DIR/menu" /usr/local/bin/menu 2>/dev/null
ln -sf "$INSTALL_DIR/menu" /usr/bin/omux 2>/dev/null
ln -sf "$INSTALL_DIR/menu" /usr/local/bin/omux 2>/dev/null
echo -e "  ${GREEN}[OK]${NC} Comandos: menu, omux"

bar
echo -e "        ${GREEN}INSTALACION COMPLETADA!${NC}"
bar
echo -e ""
echo -e "  ${CYAN}Directorio:${NC} $INSTALL_DIR"
echo -e "  ${CYAN}Comandos:${NC}   menu  |  omux"
echo -e ""
echo -e "  ${YELLOW}Para iniciar el panel escriba:${NC} menu"
echo -e ""
bar

read -p "  Iniciar panel ahora? [S/n]: " resp
if [[ "$resp" != "n" && "$resp" != "N" ]]; then
    menu
fi
