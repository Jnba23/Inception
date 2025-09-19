FROM debian:bookworm
RUN apt update \
    && apt install mariadb-server mariadb-client -y \
    && rm -rf /var/lib/apt/lists/*

COPY ./tools/mariadb-init.sh /usr/local/bin/

RUN chmod +x /usr/local/bin/mariadb-init.sh

ENTRYPOINT [ "/usr/local/bin/mariadb-init.sh" ]