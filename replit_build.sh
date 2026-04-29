#!/bin/bash
set -e

# Replit-optimized build script
echo "🚀 Starting Replit deployment..."

echo "📦 Installing Python dependencies (Replit-optimized)..."
pip install -r requirements-replit.txt --no-cache-dir --quiet

echo "✅ Dependencies installed! Starting FastAPI server..."
cd server
exec uvicorn app.main:app --host 0.0.0.0 --port 8000
