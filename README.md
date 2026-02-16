# ADMRUFUS VPS Panel

Panel de administración VPS completo - Version Libre Sin Licencia

**Autor:** @deffdrokchannel

## Instalación Rápida

```bash
bash <(curl -sL https://raw.githubusercontent.com/ANDEROSOS/admrufus-vps/main/install.sh)
```

O manualmente:

```bash
git clone https://github.com/ANDEROSOS/admrufus-vps.git
cd admrufus-vps
sudo bash install.sh
```

## Uso

Después de instalar, ejecuta:

```bash
menu
```

o

```bash
omux
```

## Funcionalidades

### [1] Administrar Cuentas (SSH/Dropbear)
- Crear usuarios SSH
- Eliminar usuarios
- Listar usuarios
- Cambiar contraseñas
- Renovar usuarios
- Monitor de conexiones

### [2] Configuración de Protocolos
- Instalar Dropbear
- Instalar Stunnel (SSL)
- Instalar Squid Proxy
- Instalar BadVPN
- Instalar WebSocket SSH (Python)
- Gestionar puertos SSH

### [3] Herramientas Extras
- Test de velocidad
- Limpiar logs
- Optimizador TCP
- Bloquear BitTorrent
- Ver uso de disco/memoria
- Monitor HTOP

### [4] Configuración del Script
- Cambiar hostname
- Cambiar zona horaria
- Reiniciar servicios
- Ver puertos abiertos
- Actualizar sistema
- Información del sistema

## Configuración Cloud Run

Para usar con Google Cloud Run, configura las variables:

```
PROXY_TARGETS=TU_IP_VPS:80
KEY_TARGETS=Tu_Clave_Secreta
```

### Payload NPV Tunnel / HTTP Injector

```
GET / HTTP/1.1[crlf]Host: tu-cloudrun.run.app[crlf]Connection: Upgrade[crlf]Upgrade: websocket[crlf]x-auth-key: Tu_Clave_Secreta[crlf][crlf]
```

**Configuración:**
- Servidor: `tu-cloudrun.run.app`
- Puerto: `443`
- SSL: `ON`
- SNI: `firebase-settings.crashlytics.com`

## Estructura del Proyecto

```
admrufus-vps/
├── install.sh          # Instalador principal
├── panel/
│   ├── menu            # Menu principal
│   ├── module.sh       # Funciones comunes
│   ├── user.sh         # Gestión de usuarios
│   ├── services.sh     # Gestión de servicios
│   ├── extras.sh       # Herramientas extras
│   ├── config.sh       # Configuración
│   └── cleanup.sh      # Limpieza de servicios
├── cloudrun/
│   ├── server.js       # Proxy WebSocket
│   ├── package.json    # Dependencias
│   ├── Dockerfile      # Container
│   └── deploy.sh       # Script de deploy
├── configs/
│   └── payload-npvtunnel.txt  # Configuración de payload
└── bin/
    └── badvpn-udpgw    # Binary BadVPN
```

## Requisitos

- Debian/Ubuntu
- Root access
- Puertos: 22, 80, 443 (abiertos en firewall)

## Licencia

Uso libre - Sin restricciones

## Créditos

- @deffdrokchannel
- Basado en ADMRufu
