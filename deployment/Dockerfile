# ===============================
# Stage 1: Node build (Vite assets)
# ===============================
FROM node:20-alpine AS build-frontend

WORKDIR /var/www/html

COPY ../app/package*.json ./
RUN npm install

COPY ../app/ .
RUN npm run build

# ===============================
# Stage 2: PHP Composer build
# ===============================
FROM php:8.3-fpm-alpine AS build-php

WORKDIR /var/www/html

# Install system deps & PHP extensions
RUN apk add --no-cache \
    git zip unzip curl icu-dev oniguruma-dev libzip-dev libpng-dev libjpeg-turbo-dev libwebp-dev libxml2-dev \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd intl zip opcache \
    && rm -rf /var/cache/apk/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Copy composer files & install deps
COPY ../app/composer.* ./
RUN composer install --no-dev --optimize-autoloader

# Copy full app
COPY ../app/ .

# Copy built assets from Node
COPY --from=build-frontend /var/www/html/public/build ./public/build

# Optimize Laravel
RUN php artisan config:cache && php artisan route:cache && php artisan view:cache

# ===============================
# Stage 3: Runtime (Nginx + PHP-FPM)
# ===============================
FROM nginx:1.27-alpine

WORKDIR /var/www/html

# Copy built app and configs
COPY --from=build-php /var/www/html /var/www/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY entrypoint.sh /entrypoint.sh
COPY supervisor.conf /etc/supervisor.conf

RUN chmod +x /entrypoint.sh

EXPOSE 80

ENTRYPOINT ["/entrypoint.sh"]
