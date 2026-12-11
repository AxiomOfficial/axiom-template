FROM rust:1.91.1-bookworm

RUN apt-get update && apt-get install -y \
    python3 curl ca-certificates build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    cd /tmp; \
    ARCHIVE="axiom-0.0.3-dev.3-linux-aarch64.tar.gz"; \
    curl -fSL "https://github.com/AxiomOfficial/axiom-template/releases/download/v0.0.3-dev.3/${ARCHIVE}" -o "$ARCHIVE"; \
    printf '%s  %s\n' 'd7a647636eb2e9592ad27498dbc8f5ab5e0d7759e3f6fca4c3d1674d3aacabd2' "$ARCHIVE" | sha256sum -c -; \
    tar -xzf "$ARCHIVE"; \
    cd axiom-0.0.3-dev.3-linux-aarch64; \
    python3 install.py verify; \
    ./install.sh --prefix /opt/axiom; \
    cd /tmp; \
    rm -rf "$ARCHIVE" axiom-0.0.3-dev.3-linux-aarch64

ENV PATH="/opt/axiom/bin:${PATH}"

WORKDIR /app

EXPOSE 3000

CMD ["axiom", "dev"]
