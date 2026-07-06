#!/bin/bash
echo "=========================================="
echo "  DeepShield - DeepFake Detection System"
echo "=========================================="

cd "$(dirname "$0")"

echo "[1/3] Checking Python..."
python3 --version || { echo "ERROR: Python3 not found"; exit 1; }

echo "[2/3] Installing dependencies..."
pip3 install -r requirements.txt -q

echo "[3/3] Starting server..."
echo ""
echo " Open browser at: http://localhost:5000"
echo " Press Ctrl+C to stop"
echo ""
cd backend
python3 app.py
