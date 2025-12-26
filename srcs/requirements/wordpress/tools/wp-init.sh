#!/bin/bash

RED="\e[31m"
BOLD="\033[1m"
BLD_RESET="\033[0m"
YELLOW="\e[33m"
GREEN="\e[32m"
RESET="\e[0m"

set -e
echo -e "$RED Initializing the web root folder ! $RESET"
#Optional : mkdir -p /var/www/html, docker creates it with the directive : WORKDIR
chown -R www-data:www-data /var/www/html
echo -e "$RED Web root ready ! $RESET"
if [ ! -f wp-load.php ]; then
    echo -e "$YELLOW Downloading wp core files ! $RESET"
    wp core download \
    --allow-root
else
    echo -e "$YELLOW wp core files exist ! $RESET"
fi

if [ ! -f wp-config.php ]; then
    echo -e "$GREEN Creating the wordpress config file ! $RESET"
    wp config create \
        --path="${WP_PATH}" \
        --dbname="${MARIADB_DB}" \
        --dbuser="${MARIADB_SCND_USR}" \
        --dbpass="${MARIADB_PW}" \
        --dbhost="${MARIADB_HOST}" \
        --allow-root

    sed -i "/That's all, stop editing/i define('WP_HOME', '${WP_URL}');" wp-config.php
    sed -i "/That's all, stop editing/i define('WP_SITEURL', '${WP_URL}');" wp-config.php

    echo -e "$GREEN wp-config.php created successfully ! $RESET"
else
    echo -e "$GREEN WordPress config file already exists ... skipping this step ! $RESET"
fi

echo -e "$RED checking if mariadb database is up ! $RESET"
until wp db check --path="${WP_PATH}" --allow-root; do
    echo -e "waiting for mariadb server !"
    sleep 2
done

if ! wp core is-installed --allow-root; then
    echo -e "$RED Installing wordpress ! $RESET"
    wp core install \
    --url="${WP_URL}" \
    --admin_user="${WP_ADMIN}" \
    --admin_password="${WP_PW}" \
    --title="${WP_TITLE}" \
    --skip-email \
    --admin_email="${WP_ADMIN_EMAIL}" \
    --allow-root
    echo -e "$RED Wordpress installed successfully ! $RESET"
else
    echo -e "$RED Wordpress installed already ! $RESET"
fi

if ! wp user get "${WP_USR}" --field=ID --allow-root >/dev/null 2>&1; then 
    wp user create "${WP_USR}" "${WP_USR_EMAIL}" \
        --role=author \
        --user_pass="${WP_PW}" \
        --allow-root
fi
apt update && apt install -y redis-tools \
    && rm -rf /var/lib/apt/lists/*
until redis-cli -h redis ping | grep "PONG"; do
    echo -e "$RED Waiting for redis to start ! $RESET"
    sleep 2
done
wp plugin install redis-cache --activate --allow-root
wp config set WP_REDIS_HOST "${REDIS_HOST}" --allow-root
wp config set WP_REDIS_PORT "${REDIS_PORT}" --allow-root
wp config set WP_CACHE true --raw --allow-root

sed -i 's|^listen = .*|listen = 0.0.0.0:9000|' "/etc/php/8.2/fpm/pool.d/www.conf"
exec php-fpm -F

