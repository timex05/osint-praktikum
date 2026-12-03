# Homelab Pulse

Lightweight, self-hosted container & host health monitor for small Linux homelabs.

![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)
![Python 3.12](https://img.shields.io/badge/python-3.12-green.svg)

## Features

- Minimal single-file HTTP status API (`/health`, `/metrics`)
- Zero external database required (SQLite / in-memory ring buffer)
- Docker & Docker Compose ready
- Low memory footprint (< 25 MB RAM on Raspberry Pi / mini-PC nodes)

## Quick Start

```bash
docker compose up -d
curl http://localhost:8088/health
```

## Documentation

Detailed documentation and design notes are available in [`docs/`](./docs/):

- [System Architecture (`docs/architecture.pdf`)](./docs/architecture.pdf)
- [Installation Guide (`docs/installation.pdf`)](./docs/installation.pdf)
- [Project Report 2025 (`docs/project-report.pdf`)](./docs/project-report.pdf)
- [API & Configuration Reference (`docs/documentation.pdf`)](./docs/documentation.pdf)

## Author

Maintained by **p-dev97** — see [p-dev97.vercel.app](https://p-dev97.vercel.app) for homelab notes and Linux tutorials.
