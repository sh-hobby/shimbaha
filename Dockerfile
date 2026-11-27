FROM debian:bookworm-slim
RUN set -eux \
    && apt-get update -qyy \
    && apt-get install -qyy --no-install-recommends --no-install-suggests \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/* /var/log/* \
    && curl -fsSL "https://github.com/SagerNet/sing-box/releases/download/v1.14.5/sing-box-1.14.5-linux-amd64.tar.gz" -o sing-box.tar.gz \
    && tar -xzvf sing-box.tar.gz -C . --strip-components=1 \
    && rm sing-box.tar.gz

COPY geoip.db /geoip.db
COPY geosite.db /geosite.db
COPY 01.json /01.json
ENTRYPOINT ["/sing-box", "run", "-C", "/"]
