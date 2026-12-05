FROM php:8.5.13-fpm

WORKDIR /var/www/html

# Dependencias del sistema
RUN apt-get update && apt-get install -y \
    build-essential \
    libpng-dev \
    openssl \
    zip \
    unzip \
    libzip-dev \
    libpq-dev \
    libjpeg-dev \
    libfreetype6-dev \
    vim \
    git \
    curl \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) \
        pdo_mysql \
        gd \
        zip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Composer
COPY --from=composer:latest /usr/bin/composer /usr/local/bin/composer

COPY composer.lock composer.json ./

# Instalar dependencias de PHP
# RUN composer install --no-interaction --prefer-dist --optimize-autoloader

COPY . .

# Permisos de Laravel
RUN chown -R www-data:www-data \
    /var/www/html/storage \
    /var/www/html/bootstrap/cache

EXPOSE 9000

CMD ["php-fpm"]
# CMD [ "php", "artisan", "serve", "--host=0.0.0.0", "--port=8000" ]
    