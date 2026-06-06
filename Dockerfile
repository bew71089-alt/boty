FROM ubuntu:latest

RUN apt-get update && apt-get install -y \
    gcc \
    make \
    libc6-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY bot_client_vps.c .

RUN gcc -o bot_client_vps bot_client_vps.c -lpthread

CMD ["./bot_client_vps"]
