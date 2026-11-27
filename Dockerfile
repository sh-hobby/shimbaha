FROM debian:bookworm-slim

RUN set -eux \
    && apt-get update -qyy \
    && apt-get install -qyy --no-install-recommends --no-install-suggests \
    ca-certificates \
    curl unzip \
    && rm -rf /var/lib/apt/lists/* /var/log/* \
    && curl -fsSL "https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip" -o xray.zip \
    && unzip -j xray.zip \
    && rm xray.zip

COPY 01.json /01.json
ENTRYPOINT ["/xray", "run", "-c", "01.json"]
