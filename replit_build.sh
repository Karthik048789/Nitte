#!/bin/bash

# Replit build script with robust error handling
set -e

trap 'echo "❌ Build failed!" && exit 1' ERR

cd "$(dirname "$0")"

echo "🚀 Replit Build Starting..."
echo "Python version: $(python --version)"
echo "Pip version: $(pip --version)"

# Step 1: Upgrade pip
echo "⬆️  Upgrading pip..."
pip install --upgrade pip setuptools wheel --quiet 2>/dev/null || true

# Step 2: Install Python dependencies
echo "📦 Installing dependencies from requirements-replit.txt..."
if [ -f "requirements-replit.txt" ]; then
    pip install -r requirements-replit.txt --no-cache-dir
else
    echo "⚠️  requirements-replit.txt not found, using server/requirements.txt..."
    pip install -r server/requirements.txt --no-cache-dir
fi

# Step 3: Verify imports
echo "✓ Checking Python imports..."
python -c "import fastapi; import uvicorn; print('✓ Core dependencies loaded')" || exit 1

# Step 4: Start server
echo "✅ Build complete! Starting FastAPI server on 0.0.0.0:8000..."
cd server
exec uvicorn app.main:app --host 0.0.0.0 --port 8000
