FROM node:24-alpine

WORKDIR /app

# Copie des fichiers de dépendances
COPY package*.json ./
COPY prisma ./prisma/

# Installation des dépendances et génération du client Prisma
RUN npm ci
RUN npx prisma@6 generate

# Copie du reste du code
COPY . .

# Exposition du port Express
EXPOSE 3000

# Commande de démarrage
CMD ["npm", "start"]