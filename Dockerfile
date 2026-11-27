FROM debian:bookworm-slim

RUN set -eux \
    && apt-get update -qyy \
    && apt-get install -qyy --no-install-recommends --no-install-suggests \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/* /var/log/* \
    && curl -fsSL "https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip" -o sing-box.tar.gz \
    && tar -xzvf sing-box.tar.gz -C . --strip-components=1 \
    && rm sing-box.tar.gz

COPY 01.json /01.json
ENTRYPOINT ["/xray", "run", "-c", "01.json"]
