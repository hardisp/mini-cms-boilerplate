# ===============================
# Base PHP + Composer image
# ===============================
FROM php:8.3-fpm-alpine

WORKDIR /var/www/html

# Install system dependencies
RUN apk add --no-cache \
    git zip unzip curl icu-dev oniguruma-dev libzip-dev \
    libpng-dev libjpeg-turbo-dev libwebp-dev libxml2-dev nodejs npm supervisor nginx \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd intl zip opcache \
    && rm -rf /var/cache/apk/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Copy Nginx config and Supervisor
COPY deployment/nginx.conf /etc/nginx/http.d/default.conf
COPY deployment/supervisor.conf /etc/supervisor.conf
COPY deployment/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

# Expose ports and start via Supervisor
EXPOSE 80
ENTRYPOINT ["/entrypoint.sh"]
