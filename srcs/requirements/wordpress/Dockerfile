FROM debian:bookworm

RUN apt update && apt install -y \
    curl \
    netcat-openbsd \
    ca-certificates \
    php8.2-fpm \
    php8.2-mysql \
    php8.2-curl \
    php8.2-zip \
    php8.2-xml \
    mariadb-client \
    && rm -rf /var/lib/apt/lists/*

#installing wordpress cli, so we can use wp instead of php wp-cli.phar
RUN curl -fsSL https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -o /usr/local/bin/wp \
    && chmod +x /usr/local/bin/wp

RUN ln -s /usr/sbin/php-fpm8.2 /usr/sbin/php-fpm

COPY ./tools/wp-init.sh /usr/local/bin/

RUN chmod +x /usr/local/bin/wp-init.sh

WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT [ "/usr/local/bin/wp-init.sh" ]