# AXIOM Application

## Docker development

Requires Docker Desktop or Docker Engine
with Docker Compose.

Run:

    docker compose up --build

Open http://localhost:3000.

Edit app.ax and design.css to develop your application.

Run tests:

    docker compose exec app axiom test

Check your application:

    docker compose exec app axiom check

Stop development:

    docker compose down

## Native development

Install the matching AXIOM version from GitHub Releases.

Then run:

    axiom dev

## Current limitations

This Docker configuration supports the blank static scaffold.
Managed stateful Docker development requires further setup.
The distributed Linux package targets ARM64.
