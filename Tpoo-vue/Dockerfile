# Utiliser l'image officielle de Node.js
FROM node:20

# Définir le répertoire de travail
WORKDIR /app

# Copier package.json et installer les dépendances
COPY package*.json ./

# Supprimer node_modules et package-lock.json avant installation
RUN rm -rf node_modules package-lock.json
RUN npm install

# Copier tout le reste de l'application
COPY . .

# Construire l'application Vue.js
RUN npm run build

# Exposer le port 8080 pour le serveur de développement Vue.js
EXPOSE 5173

# Démarrer l'application Vue.js
CMD ["npm", "run", "serve"]