# clawd.bot Management UI

This is a secure, offline-first Node.js/React web interface for managing and monitoring all agentic containers and tasks.

## Features
- Role-based access (Observe/Create)
- Monitor container status
- Plan, deploy, and orchestrate agents
- Offline-first, secure, and fast

## Usage

1. Build and deploy with:
   ```
   bash scripts/deploy.sh
   ```
2. Access the UI at http://localhost:4000 (local only by default)

## Prerequisites
- Docker & docker-compose
- External SSD mounted at `/mnt/external_ssd`
- Node.js (for local development, not needed for container)

## Security
- UI only accessible on local network by default
- No open ports to the internet unless explicitly enabled
- All data stored on external SSD for offline operation

---

For questions or to extend features, see the main README-WORKBENCH.md.
