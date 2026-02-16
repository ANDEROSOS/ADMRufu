#!/bin/bash
# Script de deploy para Google Cloud Run
# Uso: ./deploy.sh <IP_VPS:PUERTO> <AUTH_KEY>

# Configuracion
PROJECT_ID="tu-proyecto-gcp"
REGION="us-south1"
SERVICE_NAME="cloudrun-deffdrok"

# Parametros
VPS_TARGET=${1:-"TU_IP:80"}
AUTH_KEY=${2:-"Ecuador2026_Secreto"}

echo "Desplegando CloudRun Proxy..."
echo "Target: $VPS_TARGET"
echo "Auth Key: $AUTH_KEY"

# Deploy
gcloud run deploy $SERVICE_NAME \
    --source . \
    --region $REGION \
    --allow-unauthenticated \
    --set-env-vars "PROXY_TARGETS=$VPS_TARGET,KEY_TARGETS=$AUTH_KEY" \
    --timeout=300 \
    --min-instances=1 \
    --max-instances=3

echo "Deploy completado!"
echo "URL: https://$SERVICE_NAME-xxxx.$REGION.run.app"
