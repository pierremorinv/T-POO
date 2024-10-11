# Utiliser l'image officielle d'Elixir
FROM elixir:1.17.3

# Installer Hex et Rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# Installer Node.js (nécessaire pour Phoenix)
RUN curl -sL https://deb.nodesource.com/setup_14.x | bash - && \
    apt-get install -y nodejs

# Définir le répertoire de travail
WORKDIR /app

# Copier le fichier de dépendances
COPY mix.exs mix.lock ./
RUN mix deps.get

# Copier le reste de l'application
COPY . .

# Compiler l'application Phoenix
RUN mix compile

# Exposer le port Phoenix
EXPOSE 4000

# Démarrer Phoenix
CMD ["mix", "phx.server"]