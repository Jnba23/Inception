FROM debian:bookworm

#from : https://nginx.org/en/linux_packages.html#Debian
RUN apt update && apt install -y curl \
    netcat-openbsd \
    gnupg2 \
    ca-certificates \
    lsb-release \
    debian-archive-keyring 

RUN curl https://nginx.org/keys/nginx_signing.key | gpg --dearmor \
    | tee /usr/share/keyrings/nginx-archive-keyring.gpg >/dev/null
RUN echo "deb [signed-by=/usr/share/keyrings/nginx-archive-keyring.gpg] \
        http://nginx.org/packages/debian `lsb_release -cs` nginx" \
    | tee /etc/apt/sources.list.d/nginx.list

RUN printf "Package: *\nPin: origin nginx.org\nPin: release o=nginx\nPin-Priority: 900\n" \
    > /etc/apt/preferences.d/99nginx

WORKDIR /usr/local/nginx/

RUN apt update && apt install -y nginx && rm -rf /var/lib/apt/lists/*

COPY tools/nginx.conf /etc/nginx/
WORKDIR /usr/local/ssl

RUN apt install -y openssl && \
    openssl genrsa -out ca.key 4096 && \
    openssl req -x509 -new -key ca.key -sha256 -days 3650 -subj "/C=MA/ST=CB/L=CB/O=MylocalCA/OU=IT/CN=localhost" \
    -out ca.crt

CMD [ "nginx", "-g", "daemon off;" ]