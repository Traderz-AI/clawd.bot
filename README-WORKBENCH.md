# clawd.bot Workbench Orchestration

## Prerequisites
- Docker & docker-compose
- External SSD mounted at `/mnt/external_ssd`
- GitHub Desktop (Traderz-AI account)
- Node.js (for management UI, coming next)

## Usage

### 1. Deploy Containers
```
bash scripts/deploy.sh
```

### 2. Sync with GitHub
```
bash scripts/sync-github.sh
```

### 3. Add More Containers
Edit `docker-compose.yml` to add more services (trading, coding, etc.), mounting their data to `/mnt/external_ssd/<service>`.

### 4. Monitoring
- Use `docker-compose ps` to check status
- Use `docker-compose logs -f <service>` for logs

### 5. Management UI
- Coming soon: Web UI for user roles, orchestration, and agent monitoring

---

## User Roles
- **Observe**: Can view/interact, no admin/creator access
- **Create**: Full admin/creator access

## Offline/Online Separation
- All sensitive apps/data/agents run in containers on external SSD
- Online access only for account-based apps, via encrypted URLs/static links

---

## Next Steps
- Build management/orchestration UI (Node.js/React or Python/FastAPI)
- Add more containers as needed
- Integrate agentic task queue and monitoring
