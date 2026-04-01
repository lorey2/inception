FROM debian:bookworm

RUN apt-get update -y && apt-get install -y redis-server

# Allow remote connections from other containers and configure memory limits
RUN sed -i 's/bind 127.0.0.1/bind 0.0.0.0/g' /etc/redis/redis.conf && \
    sed -i 's/# maxmemory <bytes>/maxmemory 256mb/g' /etc/redis/redis.conf && \
    sed -i 's/# maxmemory-policy noeviction/maxmemory-policy allkeys-lru/g' /etc/redis/redis.conf

EXPOSE 6379

CMD ["redis-server", "--protected-mode", "no"]
