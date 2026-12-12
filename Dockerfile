FROM rust:1.91.1-bookworm

RUN apt-get update && apt-get install -y \
    python3 curl ca-certificates build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    cd /tmp; \
    ARCHIVE="axiom-0.0.3-dev.5-linux-aarch64.tar.gz"; \
    curl -fSL "https://github.com/AxiomOfficial/axiom-template/releases/download/v0.0.3-dev.5/${ARCHIVE}" -o "$ARCHIVE"; \
    printf '%s  %s\n' 'ebb169bd56d74d228c1133b0f1521fde776e18e49ecb3894dc985be8954e6d4f' "$ARCHIVE" | sha256sum -c -; \
    tar -xzf "$ARCHIVE"; \
    cd axiom-0.0.3-dev.5-linux-aarch64; \
    python3 install.py verify; \
    ./install.sh --prefix /opt/axiom; \
    cd /tmp; \
    rm -rf "$ARCHIVE" axiom-0.0.3-dev.5-linux-aarch64

ENV PATH="/opt/axiom/bin:${PATH}"

WORKDIR /app

EXPOSE 3000

CMD ["axiom", "dev"]
