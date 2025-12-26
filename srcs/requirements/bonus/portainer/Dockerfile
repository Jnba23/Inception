FROM debian:bookworm

RUN apt update && apt install -y curl \
    tar \
    gzip

COPY ./tools/portainer-init.sh /usr/local/bin

RUN chmod +x /usr/local/bin/portainer-init.sh

ENTRYPOINT [ "/usr/local/bin/portainer-init.sh" ]