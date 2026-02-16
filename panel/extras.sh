#!/bin/bash
# HERRAMIENTAS EXTRAS - Panel VPS Completo
# @deffdrokchannel

source /etc/omux/module.sh 2>/dev/null || source "$(dirname "$0")/module.sh"

# Test de velocidad
speed_test() {
    title "TEST DE VELOCIDAD"

    echo -e "  ${CYAN}Instalando speedtest-cli...${NC}"
    apt-get install -y speedtest-cli &>/dev/null || pip3 install speedtest-cli &>/dev/null

    if command -v speedtest-cli &>/dev/null; then
        echo -e "  ${YELLOW}Ejecutando test de velocidad...${NC}"
        bar2
        speedtest-cli
    else
        echo -e "  ${RED}No se pudo instalar speedtest-cli${NC}"
    fi
    enter
}

# Limpiar logs
limpiar_logs() {
    title "LIMPIAR LOGS DEL SISTEMA"

    echo -e "  ${YELLOW}Limpiando logs...${NC}"
    bar2

    truncate -s 0 /var/log/syslog 2>/dev/null
    truncate -s 0 /var/log/auth.log 2>/dev/null
    truncate -s 0 /var/log/messages 2>/dev/null
    truncate -s 0 /var/log/kern.log 2>/dev/null
    truncate -s 0 /var/log/daemon.log 2>/dev/null
    truncate -s 0 /var/log/debug 2>/dev/null
    rm -rf /var/log/*.gz 2>/dev/null
    rm -rf /var/log/*.1 2>/dev/null
    rm -rf /var/log/*.old 2>/dev/null

    journalctl --vacuum-time=1d &>/dev/null

    apt-get clean &>/dev/null
    apt-get autoclean &>/dev/null

    echo -e "  ${GREEN}Logs limpiados correctamente!${NC}"
    enter
}

# Optimizar TCP
tcp_speed() {
    title "OPTIMIZADOR TCP SPEED"

    if grep -q "^#ADM_TCP" /etc/sysctl.conf 2>/dev/null; then
        echo -e "  ${GREEN}TCP Speed: [ACTIVADO]${NC}"
        bar2
        read -p "  Desea DESACTIVAR? [s/N]: " resp
        if [[ "$resp" == "s" || "$resp" == "S" ]]; then
            sed -i '/#ADM_TCP/,/tcp_slow_start_after_idle/d' /etc/sysctl.conf
            sysctl -p &>/dev/null
            echo -e "  ${YELLOW}TCP Speed desactivado${NC}"
        fi
    else
        echo -e "  ${RED}TCP Speed: [DESACTIVADO]${NC}"
        bar2
        read -p "  Desea ACTIVAR? [S/n]: " resp
        if [[ "$resp" != "n" && "$resp" != "N" ]]; then
            cat >> /etc/sysctl.conf <<EOF
#ADM_TCP
net.ipv4.tcp_window_scaling = 1
net.core.rmem_max = 16777216
net.core.wmem_max = 16777216
net.ipv4.tcp_rmem = 4096 87380 16777216
net.ipv4.tcp_wmem = 4096 16384 16777216
net.ipv4.tcp_low_latency = 1
net.ipv4.tcp_slow_start_after_idle = 0
EOF
            sysctl -p &>/dev/null
            echo -e "  ${GREEN}TCP Speed activado!${NC}"
        fi
    fi
    enter
}

# Bloquear BitTorrent
bloquear_torrent() {
    title "BLOQUEAR BITTORRENT"

    if iptables -L | grep -q "torrent" 2>/dev/null; then
        echo -e "  ${GREEN}BitTorrent: [BLOQUEADO]${NC}"
        bar2
        read -p "  Desea DESBLOQUEAR? [s/N]: " resp
        if [[ "$resp" == "s" || "$resp" == "S" ]]; then
            iptables -D OUTPUT -p tcp --dport 6881:6889 -j DROP 2>/dev/null
            iptables -D OUTPUT -p udp --dport 6881:6889 -j DROP 2>/dev/null
            echo -e "  ${YELLOW}BitTorrent desbloqueado${NC}"
        fi
    else
        echo -e "  ${RED}BitTorrent: [PERMITIDO]${NC}"
        bar2
        read -p "  Desea BLOQUEAR? [S/n]: " resp
        if [[ "$resp" != "n" && "$resp" != "N" ]]; then
            iptables -A OUTPUT -p tcp --dport 6881:6889 -j DROP -m comment --comment "torrent"
            iptables -A OUTPUT -p udp --dport 6881:6889 -j DROP -m comment --comment "torrent"
            echo -e "  ${GREEN}BitTorrent bloqueado!${NC}"
        fi
    fi
    enter
}

# Ver uso de disco
uso_disco() {
    title "USO DE DISCO"

    echo -e "  ${CYAN}Espacio en disco:${NC}"
    bar2
    df -h | grep -E "^/dev|^Filesystem"
    bar2
    echo -e "\n  ${CYAN}Directorios mas grandes:${NC}"
    bar2
    du -sh /var/* 2>/dev/null | sort -rh | head -10
    enter
}

# Ver uso de memoria
uso_memoria() {
    title "USO DE MEMORIA"

    echo -e "  ${CYAN}Memoria RAM:${NC}"
    bar2
    free -h
    bar2
    echo -e "\n  ${CYAN}Procesos con mas memoria:${NC}"
    bar2
    ps aux --sort=-%mem | head -11
    enter
}

# Monitor de conexiones
monitor_conexiones() {
    title "MONITOR DE CONEXIONES"

    echo -e "  ${CYAN}Conexiones activas por puerto:${NC}"
    bar2
    ss -tuln | grep LISTEN
    bar2
    echo -e "\n  ${CYAN}Conexiones establecidas:${NC}"
    bar2
    ss -tn state established | head -20
    enter
}

# Instalar HTOP
instalar_htop() {
    title "MONITOR HTOP"

    if ! command -v htop &>/dev/null; then
        echo -e "  ${YELLOW}Instalando htop...${NC}"
        apt-get install -y htop &>/dev/null
    fi

    if command -v htop &>/dev/null; then
        htop
    else
        echo -e "  ${RED}No se pudo instalar htop${NC}"
        enter
    fi
}

# Reiniciar iptables
reiniciar_iptables() {
    title "REINICIAR IPTABLES"

    echo -e "  ${RED}ADVERTENCIA: Esto eliminara todas las reglas de firewall${NC}"
    bar2
    read -p "  Confirmar? [s/N]: " resp

    if [[ "$resp" == "s" || "$resp" == "S" ]]; then
        iptables -F
        iptables -X
        iptables -t nat -F
        iptables -t nat -X
        iptables -t mangle -F
        iptables -t mangle -X
        iptables -P INPUT ACCEPT
        iptables -P FORWARD ACCEPT
        iptables -P OUTPUT ACCEPT
        echo -e "  ${GREEN}Iptables reiniciado!${NC}"
    else
        echo -e "  ${YELLOW}Cancelado${NC}"
    fi
    enter
}

# Menu de herramientas extras
menu_extras() {
    while true; do
        title "HERRAMIENTAS EXTRAS"

        echo -e "  ${GREEN}[1]${NC} > Test de Velocidad"
        echo -e "  ${GREEN}[2]${NC} > Limpiar Logs del Sistema"
        echo -e "  ${GREEN}[3]${NC} > Optimizador TCP Speed"
        echo -e "  ${GREEN}[4]${NC} > Bloquear BitTorrent"
        bar2
        echo -e "  ${GREEN}[5]${NC} > Ver Uso de Disco"
        echo -e "  ${GREEN}[6]${NC} > Ver Uso de Memoria"
        echo -e "  ${GREEN}[7]${NC} > Monitor de Conexiones"
        echo -e "  ${GREEN}[8]${NC} > Monitor HTOP"
        bar2
        echo -e "  ${GREEN}[9]${NC} > Reiniciar Iptables"
        echo -e "  ${RED}[0]${NC} > Volver"

        bar
        read -p "  Opcion: " opc

        case $opc in
            1) speed_test ;;
            2) limpiar_logs ;;
            3) tcp_speed ;;
            4) bloquear_torrent ;;
            5) uso_disco ;;
            6) uso_memoria ;;
            7) monitor_conexiones ;;
            8) instalar_htop ;;
            9) reiniciar_iptables ;;
            0) return ;;
            *) msg -red "  Opcion invalida" && sleep 1 ;;
        esac
    done
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && menu_extras
