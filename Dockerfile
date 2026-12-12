FROM rust:1.91.1-bookworm

RUN apt-get update && apt-get install -y \
    python3 curl ca-certificates build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    cd /tmp; \
    ARCHIVE="axiom-0.0.3-dev.4-linux-aarch64.tar.gz"; \
    curl -fSL "https://github.com/AxiomOfficial/axiom-template/releases/download/v0.0.3-dev.4/${ARCHIVE}" -o "$ARCHIVE"; \
    printf '%s  %s\n' '8d5300cde9225560ba3ab91d75c18840d0d63f472477bb2e584e0f73d9632bad' "$ARCHIVE" | sha256sum -c -; \
    tar -xzf "$ARCHIVE"; \
    cd axiom-0.0.3-dev.4-linux-aarch64; \
    python3 install.py verify; \
    ./install.sh --prefix /opt/axiom; \
    cd /tmp; \
    rm -rf "$ARCHIVE" axiom-0.0.3-dev.4-linux-aarch64

ENV PATH="/opt/axiom/bin:${PATH}"

WORKDIR /app

EXPOSE 3000

CMD ["axiom", "dev"]
