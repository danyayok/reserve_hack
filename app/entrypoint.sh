#!/usr/bin/env bash
set -e

echo "Waiting for Postgres..."
until pg_isready -h ${POSTGRES_HOST:-postgres} -p 5432 -U ${POSTGRES_USER}; do
  sleep 1
done

if [ -f "./alembic.ini" ]; then
  echo "Running Alembic migrations..."
  alembic upgrade head || true
fi

exec uvicorn app.main:app --host 0.0.0.0 --port 8000
