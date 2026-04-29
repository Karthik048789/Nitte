#!/bin/bash
set -e

echo "📦 Installing Python dependencies..."
cd server
pip install -r requirements.txt --quiet
cd ..

echo "📦 Installing frontend dependencies..."
cd client
npm ci --legacy-peer-deps
echo "🏗️  Building frontend..."
npm run build
cd ..

echo "✅ Build complete! Starting server..."
cd server
exec uvicorn app.main:app --host 0.0.0.0 --port 8000
