ARG PHP_VERSION=8.4

FROM hubdocker.libriciel.fr/php:${PHP_VERSION}-cli

RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip \
    && rm -rf /var/lib/apt/lists/*

# mbstring (requis par PHPUnit) n'est plus compilé dans l'image PHP 8.6 : on l'installe quand il manque.
RUN if ! php -m | grep -qx mbstring; then \
        apt-get update \
        && apt-get install -y --no-install-recommends libonig-dev \
        && docker-php-ext-install mbstring \
        && rm -rf /var/lib/apt/lists/*; \
    fi

# Xdebug (couverture de code) : pas encore de version stable pour PHP 8.6, dont l'image ne fournit plus pecl.
# Les tests y tournent sans couverture ; la couverture envoyée à Sonar vient de PHP 8.4.
RUN if php -r 'exit(PHP_VERSION_ID < 80600 ? 0 : 1);'; then \
        pecl install xdebug && docker-php-ext-enable xdebug; \
    fi
ENV XDEBUG_MODE=coverage

COPY --from=hubdocker.libriciel.fr/composer:2 /usr/bin/composer /usr/bin/composer

ARG UID=1000
ARG GID=1000
RUN groupadd --gid ${GID} app \
    && useradd --uid ${UID} --gid ${GID} --create-home app \
    && mkdir /app \
    && chown app:app /app

USER app
WORKDIR /app

COPY --chown=app:app . /app
RUN composer install --no-interaction --prefer-dist
