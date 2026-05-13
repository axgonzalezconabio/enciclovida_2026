# Dockerfile
FROM ruby:3.3.6-slim

# Instalar dependencias
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    git \
    libpq-dev \
    nodejs \
    npm \
    postgresql-client \
    vim \
    curl \
    && rm -rf /var/lib/apt/lists/*
    
RUN apt-get update -qq && apt-get install -y \
  build-essential \
  default-mysql-client \
  default-libmysqlclient-dev

WORKDIR /rails

# Copiar Gemfiles y instalar
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copiar el resto de la aplicación
COPY . .

# Configurar para desarrollo
ENV RAILS_ENV=development
ENV BUNDLE_DEPLOYMENT=0
ENV BUNDLE_FROZEN=0
ENV SOLID_URL=http://solid:8080

EXPOSE 3000
CMD ["rails", "server", "-b", "0.0.0.0"]