#!/bin/bash
# deploy.sh - Deploy and monitor all containers for clawd.bot workbench
# Prerequisites: Docker, docker-compose, external SSD mounted at /mnt/external_ssd

set -e

# Check Docker
if ! command -v docker &> /dev/null; then
  echo "Docker not found. Please install Docker." >&2
  exit 1
fi

# Check docker-compose
if ! command -v docker-compose &> /dev/null; then
  echo "docker-compose not found. Please install docker-compose." >&2
  exit 1
fi

# Check SSD mount
if [ ! -d "/mnt/external_ssd" ]; then
  echo "External SSD not mounted at /mnt/external_ssd. Please mount it." >&2
  exit 1
fi

# Deploy containers
echo "Deploying containers..."
docker-compose up -d

echo "All containers deployed."

echo "Container status:"
docker-compose ps

echo "To monitor logs:"
echo "  docker-compose logs -f <service>"
