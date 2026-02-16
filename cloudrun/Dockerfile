FROM node:18-slim

WORKDIR /app

# Copiar archivos de package desde el build path
COPY package*.json ./

# Instalar dependencias
RUN npm install --omit=dev

# Copiar el resto del código
COPY . .

# Puerto
EXPOSE 8080

# Comando de inicio
CMD ["node", "server.js"]
