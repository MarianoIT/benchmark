# Multi-stage build for PHP Laravel
FROM php:8.3-cli-alpine AS base

# Install Composer and dependencies
RUN apk add --no-cache \
    bash \
    curl \
    git \
    unzip \
    apache2-utils \
    && curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer \
    && rm -rf /var/cache/apk/*

WORKDIR /app

# Copy composer files first for better caching
COPY app/composer.json .

# Install Laravel dependencies
RUN composer install --no-dev --optimize-autoloader --no-interaction

# Copy application files
COPY app/ .

# Make run script executable
RUN chmod +x run.sh

EXPOSE 5517

CMD ["./run.sh"]