FROM debian:bookworm

RUN apt update && apt install -y lighttpd
COPY ./tools/stat_ws.html /var/www/html/index.html
RUN chown -R www-data:www-data /var/www/html/index.html
EXPOSE 80
CMD [ "lighttpd", "-D", "-f", "/etc/lighttpd/lighttpd.conf" ]