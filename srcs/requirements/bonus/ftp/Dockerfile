FROM debian:bookworm

COPY ./tools/ftp_init.sh /usr/local/bin/

RUN chmod +x /usr/local/bin/ftp_init.sh

ENTRYPOINT [ "/usr/local/bin/ftp_init.sh" ]