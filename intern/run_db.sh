#!/bin/sh
docker rm -f pg-csv 2>/dev/null || true
docker run -d \
  --name pg-csv \
  --restart unless-stopped \
  -p 5435:5432 \
  -e POSTGRES_DB=baocao \
  -e POSTGRES_USER=baocao \
  -e POSTGRES_PASSWORD=csv2026 \
  -v pgdata-csv:/var/lib/postgresql/data \
  postgres:15-alpine
