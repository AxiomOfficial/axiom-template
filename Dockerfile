FROM rust:1.91.1-bookworm

RUN apt-get update && apt-get install -y \
    python3 curl ca-certificates build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    cd /tmp; \
    ARCHIVE="axiom-0.0.3-dev.2-linux-aarch64.tar.gz"; \
    curl -fSL "https://github.com/AxiomOfficial/axiom-template/releases/download/v0.0.3-dev.2/${ARCHIVE}" -o "$ARCHIVE"; \
    printf '%s  %s\n' '8be19ae3652c74934325de6f28ed5eb3d9468dc0702a63dfda12eda5d73d0d0e' "$ARCHIVE" | sha256sum -c -; \
    tar -xzf "$ARCHIVE"; \
    cd axiom-0.0.3-dev.2-linux-aarch64; \
    python3 install.py verify; \
    ./install.sh --prefix /opt/axiom; \
    cd /tmp; \
    rm -rf "$ARCHIVE" axiom-0.0.3-dev.2-linux-aarch64

ENV PATH="/opt/axiom/bin:${PATH}"

WORKDIR /app

EXPOSE 3000

CMD ["axiom", "dev"]
