FROM raxetul/alpine-s6-base

LABEL maintainer="Emrah URHAN <raxetul@gmail.com>"

COPY s6-rc.d /etc/s6-overlay/s6-rc.d

RUN apk add --no-cache nginx \
  && mkdir -p /run/nginx \
  && chmod +x /etc/s6-overlay/s6-rc.d/nginx/run

## ENTRYPOINT (/init from s6-overlay) is inherited from alpine-s6-base. Do not override it.
