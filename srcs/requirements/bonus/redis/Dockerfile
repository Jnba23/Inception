FROM debian:bookworm

COPY ./tools/redis_init.sh /usr/local/bin
RUN apt update && apt install -y lsb-release \
    curl \
    gpg
RUN curl -fsSL https://packages.redis.io/gpg | gpg --dearmor -o /usr/share/keyrings/redis-archive-keyring.gpg
RUN chmod 644 /usr/share/keyrings/redis-archive-keyring.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/redis-archive-keyring.gpg] https://packages.redis.io/deb $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/redis.list
RUN chmod +x /usr/local/bin/redis_init.sh
RUN apt update && apt install -y redis \
    && rm -rf /var/lib/apt/lists/*
ENTRYPOINT [ "/usr/local/bin/redis_init.sh" ]