# Dockerfile for Phoenix backend
FROM elixir:1.14-alpine AS build

# Install dependencies
RUN apk add --no-cache build-base npm git

# Set working directory
WORKDIR /app

# Install Hex + Rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# Cache elixir deps
COPY mix.exs mix.lock ./
RUN mix deps.get

# Copy the rest of the application code
COPY . .

# Compile the application
RUN mix deps.compile
RUN mix compile

# Expose port
EXPOSE 4000

# Run the Phoenix server
CMD ["mix", "phx.server"]