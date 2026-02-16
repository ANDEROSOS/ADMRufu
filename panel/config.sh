#!/bin/bash
# CONFIGURACION DEL SCRIPT - Panel VPS Completo
# @deffdrokchannel

source /etc/omux/module.sh 2>/dev/null || source "$(dirname "$0")/module.sh"

# Cambiar hostname
cambiar_hostname() {
    title "CAMBIAR HOSTNAME"

    echo -e "  ${CYAN}Hostname actual: ${WHITE}$(hostname)${NC}"
    bar2
    read -p "  Nuevo hostname: " nuevo_host

    if [[ -n "$nuevo_host" ]]; then
        hostnamectl set-hostname "$nuevo_host"
        echo -e "  ${GREEN}Hostname cambiado a: $nuevo_host${NC}"
        echo -e "  ${YELLOW}Reinicie el VPS para aplicar completamente${NC}"
    else
        echo -e "  ${RED}Hostname vacio, cancelado${NC}"
    fi
    enter
}

# Cambiar zona horaria
cambiar_timezone() {
    title "CAMBIAR ZONA HORARIA"

    echo -e "  ${CYAN}Zona horaria actual: ${WHITE}$(timedatectl | grep "Time zone" | awk '{print $3}')${NC}"
    echo -e "  ${CYAN}Hora actual: ${WHITE}$(date)${NC}"
    bar2

    echo -e "  ${GREEN}[1]${NC} > Mexico (America/Mexico_City)"
    echo -e "  ${GREEN}[2]${NC} > Argentina (America/Buenos_Aires)"
    echo -e "  ${GREEN}[3]${NC} > Colombia (America/Bogota)"
    echo -e "  ${GREEN}[4]${NC} > Peru (America/Lima)"
    echo -e "  ${GREEN}[5]${NC} > Chile (America/Santiago)"
    echo -e "  ${GREEN}[6]${NC} > Ecuador (America/Guayaquil)"
    echo -e "  ${GREEN}[7]${NC} > Venezuela (America/Caracas)"
    echo -e "  ${GREEN}[8]${NC} > Espana (Europe/Madrid)"
    echo -e "  ${GREEN}[9]${NC} > USA Eastern (America/New_York)"
    echo -e "  ${RED}[0]${NC} > Volver"

    bar
    read -p "  Opcion: " opc

    case $opc in
        1) timedatectl set-timezone America/Mexico_City ;;
        2) timedatectl set-timezone America/Buenos_Aires ;;
        3) timedatectl set-timezone America/Bogota ;;
        4) timedatectl set-timezone America/Lima ;;
        5) timedatectl set-timezone America/Santiago ;;
        6) timedatectl set-timezone America/Guayaquil ;;
        7) timedatectl set-timezone America/Caracas ;;
        8) timedatectl set-timezone Europe/Madrid ;;
        9) timedatectl set-timezone America/New_York ;;
        0) return ;;
        *) echo -e "  ${RED}Opcion invalida${NC}"; sleep 1; return ;;
    esac

    echo -e "\n  ${GREEN}Zona horaria cambiada!${NC}"
    echo -e "  ${CYAN}Nueva hora: ${WHITE}$(date)${NC}"
    enter
}

# Reiniciar servicios
reiniciar_servicios() {
    title "REINICIAR SERVICIOS"

    echo -e "  ${YELLOW}Reiniciando servicios...${NC}"
    bar2

    services="ssh dropbear stunnel4 squid badvpn ws-ssh"

    for svc in $services; do
        if systemctl is-enabled "$svc" &>/dev/null; then
            echo -ne "  Reiniciando $svc... "
            if systemctl restart "$svc" &>/dev/null; then
                echo -e "${GREEN}[OK]${NC}"
            else
                echo -e "${RED}[FAIL]${NC}"
            fi
        fi
    done

    bar
    echo -e "  ${GREEN}Servicios reiniciados${NC}"
    enter
}

# Ver estado de servicios
estado_servicios() {
    title "ESTADO DE SERVICIOS"

    echo -e "  ${CYAN}Estado de servicios instalados:${NC}"
    bar2

    services="ssh sshd dropbear stunnel4 squid squid3 badvpn ws-ssh"

    for svc in $services; do
        status=$(systemctl is-active "$svc" 2>/dev/null)
        if [[ "$status" == "active" ]]; then
            printf "  %-25s ${GREEN}[ACTIVO]${NC}\n" "$svc"
        elif [[ "$status" == "inactive" ]]; then
            printf "  %-25s ${RED}[INACTIVO]${NC}\n" "$svc"
        fi
    done

    bar
    enter
}

# Ver puertos abiertos
ver_puertos() {
    title "PUERTOS ABIERTOS"

    echo -e "  ${CYAN}Puertos en escucha:${NC}"
    bar2
    ss -tuln | grep LISTEN | awk '{print "  "$1" "$4" "$5}' | column -t
    enter
}

# Actualizar sistema
actualizar_sistema() {
    title "ACTUALIZAR SISTEMA"

    echo -e "  ${YELLOW}Actualizando repositorios...${NC}"
    bar2
    apt-get update -y

    bar
    echo -e "  ${YELLOW}Actualizando paquetes...${NC}"
    bar2
    apt-get upgrade -y

    bar
    echo -e "  ${GREEN}Sistema actualizado!${NC}"
    enter
}

# Cambiar password root
cambiar_pass_root() {
    title "CAMBIAR PASSWORD ROOT"

    echo -e "  ${RED}ADVERTENCIA: Cambiara la contrasena de root${NC}"
    bar2
    read -p "  Continuar? [s/N]: " resp

    if [[ "$resp" == "s" || "$resp" == "S" ]]; then
        passwd root
    else
        echo -e "  ${YELLOW}Cancelado${NC}"
    fi
    enter
}

# Informacion del sistema
info_sistema() {
    title "INFORMACION DEL SISTEMA"

    echo -e "  ${CYAN}Sistema Operativo:${NC}"
    echo -e "  $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
    bar2

    echo -e "  ${CYAN}Kernel:${NC} $(uname -r)"
    echo -e "  ${CYAN}Arquitectura:${NC} $(uname -m)"
    echo -e "  ${CYAN}Hostname:${NC} $(hostname)"
    echo -e "  ${CYAN}Uptime:${NC} $(uptime -p)"
    bar2

    echo -e "  ${CYAN}CPU:${NC}"
    echo -e "  $(grep "model name" /proc/cpuinfo | head -1 | cut -d':' -f2)"
    echo -e "  ${CYAN}Nucleos:${NC} $(nproc)"
    bar2

    echo -e "  ${CYAN}Memoria RAM:${NC}"
    free -h | grep Mem | awk '{print "  Total: "$2"  Usado: "$3"  Libre: "$4}'
    bar2

    echo -e "  ${CYAN}Disco:${NC}"
    df -h / | tail -1 | awk '{print "  Total: "$2"  Usado: "$3" ("$5")  Libre: "$4}'

    bar
    enter
}

# Menu de configuracion
menu_config() {
    while true; do
        title "CONFIGURACION DEL SCRIPT"

        echo -e "  ${GREEN}[1]${NC} > Cambiar Hostname"
        echo -e "  ${GREEN}[2]${NC} > Cambiar Zona Horaria"
        echo -e "  ${GREEN}[3]${NC} > Reiniciar Servicios"
        bar2
        echo -e "  ${GREEN}[4]${NC} > Estado de Servicios"
        echo -e "  ${GREEN}[5]${NC} > Ver Puertos Abiertos"
        echo -e "  ${GREEN}[6]${NC} > Actualizar Sistema"
        bar2
        echo -e "  ${GREEN}[7]${NC} > Cambiar Password Root"
        echo -e "  ${GREEN}[8]${NC} > Informacion del Sistema"
        echo -e "  ${RED}[0]${NC} > Volver"

        bar
        read -p "  Opcion: " opc

        case $opc in
            1) cambiar_hostname ;;
            2) cambiar_timezone ;;
            3) reiniciar_servicios ;;
            4) estado_servicios ;;
            5) ver_puertos ;;
            6) actualizar_sistema ;;
            7) cambiar_pass_root ;;
            8) info_sistema ;;
            0) return ;;
            *) msg -red "  Opcion invalida" && sleep 1 ;;
        esac
    done
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && menu_config
