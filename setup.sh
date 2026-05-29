#!/bin/bash

set -e

echo "Updating system..."
sudo apt update && sudo apt install -y git python3 python3-venv ffmpeg

echo "Cloning repo..."
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
cd YOUR_REPO

echo "Creating venv..."
python3 -m venv venv
source venv/bin/activate

echo "Installing dependencies..."
pip install --upgrade pip

# IMPORTANT: your locked working environment
pip install -r requirements.lock.txt

echo "Done. Starting server..."

python main.py --listen 0.0.0.0 --port 8188
