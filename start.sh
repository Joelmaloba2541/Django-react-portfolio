#!/bin/bash
# start.sh – helper script for local development with Docker Compose

set -e

echo "🚀 Building Docker images..."
docker-compose build

echo "📦 Starting services..."
docker-compose up -d

echo "⏳ Waiting for backend to be ready..."
sleep 5

echo "⚙️ Running Django migrations..."
docker-compose exec backend python manage.py migrate --noinput

echo "👤 Creating superuser (if not already created)..."
docker-compose exec backend python manage.py createsuperuser --noinput || true

echo "✅ All services are running!"
echo "Frontend: http://localhost:5173"
echo "Backend API: http://localhost:8000/api/"
echo "Admin: http://localhost:8000/admin/"
