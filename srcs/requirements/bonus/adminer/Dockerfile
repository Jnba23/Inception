FROM debian:bookworm

RUN apt update && apt install -y adminer \
    curl \
    netcat-openbsd \
    php8.2-fpm \
    php8.2-mysql \
    php8.2-curl \
    php8.2-zip \
    php8.2-xml \
    && rm -rf /var/lib/apt/lists/*
    
RUN ln -s /usr/sbin/php-fpm8.2 /usr/sbin/php-fpm

COPY ./tools/admin-init.sh /usr/local/bin

RUN chmod +x /usr/local/bin/admin-init.sh

ENTRYPOINT [ "/usr/local/bin/admin-init.sh" ]