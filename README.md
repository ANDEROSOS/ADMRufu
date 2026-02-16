# ADMRUFUS VPS Panel - ADM CLON

Panel de administración VPS completo - Version Libre Sin Licencia

**Autor:** @deffdrokchannel

---

## VPS ADM CLON - Configuración Completa

```
════════════════════════════════════════════════════════════
                      @deffdrokchannel
╔══════════════════════════════════════════════════════════╗
  S.O:    Debian GNU/Linux 12 (bookworm)
  IP:     34.19.51.198
  Panel:  ADMRUFUS VPS - Version Libre
╚══════════════════════════════════════════════════════════╝
════════════════════════════════════════════════════════════
```

---

## Instalación Rápida

```bash
bash <(curl -sL https://raw.githubusercontent.com/ANDEROSOS/ADMRufu/master/install.sh)
```

O manualmente:

```bash
git clone https://github.com/ANDEROSOS/ADMRufu.git
cd ADMRufu
sudo bash install.sh
```

Después ejecuta: `menu`

---

## Configuración NPV Tunnel (FUNCIONA 100%)

| Campo | Valor |
|-------|-------|
| **Protocol** | SSH-TLS-Payload |
| **SSH Host** | firebase-settings.crashlytics.com |
| **SSH Port** | 443 |
| **Udpgw Port** | 7300 |
| **TLS Version** | TLS 1.2 |
| **SNI** | firebase-settings.crashlytics.com |

### Payload (copiar exacto):

```
GET / HTTP/1.1[crlf]Host: cloudrun-deffdrok-1029036414572.us-south1.run.app[crlf]Connection: Upgrade[crlf]Upgrade: websocket[crlf]x-auth-key: Ecuador2026_Secreto[crlf][crlf]
```

### Datos SSH:
- **Usuario:** (crear en panel con `menu` opción 1)
- **Password:** (el que configures)

---

## Cloud Run Configuration

**URL:** `https://cloudrun-deffdrok-1029036414572.us-south1.run.app`

**Variables de entorno:**
```
PROXY_TARGETS=34.19.51.198:80
KEY_TARGETS=Ecuador2026_Secreto
```

**Deploy en Cloud Run:**
```bash
cd cloudrun
gcloud run deploy cloudrun-deffdrok \
    --source . \
    --region us-south1 \
    --allow-unauthenticated \
    --set-env-vars "PROXY_TARGETS=TU_IP:80,KEY_TARGETS=Tu_Clave" \
    --timeout=300 \
    --min-instances=1
```

---

## Funcionalidades del Panel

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

---

## Estructura del Proyecto

```
ADMRufu/
├── install.sh              # Instalador principal
├── README.md               # Este archivo
├── panel/
│   ├── menu                # Menu principal
│   ├── module.sh           # Funciones comunes
│   ├── user.sh             # Gestión de usuarios
│   ├── services.sh         # Gestión de servicios
│   ├── extras.sh           # Herramientas extras
│   ├── config.sh           # Configuración
│   └── cleanup.sh          # Limpieza de servicios
├── cloudrun/
│   ├── server.js           # Proxy WebSocket
│   ├── package.json        # Dependencias Node.js
│   ├── Dockerfile          # Container Docker
│   └── deploy.sh           # Script de deploy
├── configs/
│   └── NPV-TUNNEL-CONFIG.txt  # Config NPV Tunnel completa
└── bin/
    └── badvpn-udpgw        # Binary BadVPN
```

---

## Servicios Activos en el VPS

| Servicio | Puerto | Estado |
|----------|--------|--------|
| SSH | 22 | Activo |
| WebSocket Python | 80 | Activo |
| BadVPN UDPGW | 7300 | Activo |

---

## Requisitos

- Debian/Ubuntu
- Root access
- Puertos abiertos: 22, 80, 443, 7300

---

## Licencia

Uso libre - Sin restricciones

## Créditos

- @deffdrokchannel
- Basado en ADMRufu
