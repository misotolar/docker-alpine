FROM alpine:3.25.0

LABEL org.opencontainers.image.url="https://github.com/misotolar/docker-alpine"
LABEL org.opencontainers.image.description="Alpine Linux base image"
LABEL org.opencontainers.image.authors="Michal Sotolar <michal@sotolar.com>"

COPY resources/entrypoint-hooks.sh  /usr/local/bin/entrypoint-hooks.sh
COPY resources/entrypoint-hooks.sh  /usr/local/bin/entrypoint-post-hooks.sh
COPY resources/entrypoint-common.sh /usr/local/bin/entrypoint-common.sh

RUN set -ex; \
    apk add --no-cache \
        shadow \
    ; \
    rm -rf \
        /var/cache/apk/* \
        /var/tmp/* \
        /tmp/*
