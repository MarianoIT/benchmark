# Multi-stage build for PHP Symfony-style
FROM php:8.3-cli-alpine AS base

# Install minimal dependencies
RUN apk add --no-cache \
    bash \
    apache2-utils \
    && rm -rf /var/cache/apk/*

WORKDIR /app

# Copy application files
COPY app/index.php .
COPY app/composer.json .
COPY app/run.sh .

# Make run script executable
RUN chmod +x run.sh

EXPOSE 5518

CMD ["./run.sh"]