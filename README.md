# Your AXIOM application

Edit `app.ax`, templates, CSS and optional JavaScript to build your application.
Choose services and resource limits in `axiom.config.toml`; keep secrets in private
environment settings. `storage/` and `.env*` contain private development data.

Read the [official AXIOM documentation](https://github.com/AxiomOfficial/axiom-docs)
for language, inline/modular examples, native authentication, services, configuration,
testing and deployment. Use the documentation matching `axiom.lock` (0.0.3-dev.4).

With the native CLI and Rust/Cargo 1.91.1 plus a C linker installed:

```sh
axiom check
axiom test
axiom dev
```

Open http://localhost:3000. If this GitHub template includes `compose.yaml`, Docker
supplies the toolchain: run `docker compose up --build` instead. Ordinary schema-2
apps use private SQLite/local services; external providers require explicit config.

The native-auth starter uses invitations by default. To enable consumer signup,
choose `registration public;` in identity. Verification defaults to `required`;
choose `optional` or `disabled` explicitly for different application requirements.
See the native authentication reference before changing access policies.

Build production with `axiom build --profile production` after configuring HTTPS,
SMTP where needed, persistent private storage and backups. Build on the target
OS/architecture. The official deployment guide covers approved migrations/updates.
