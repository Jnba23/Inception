#!/bin/bash

set -e

mkdir -p /var/www/adminer
curl -L "https://www.adminer.org/latest.php" -o /var/www/adminer/adminer.php


sed -i 's|^listen = .*|listen = 0.0.0.0:9000|' "/etc/php/8.2/fpm/pool.d/www.conf"
exec php-fpm -F