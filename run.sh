#!/bin/bash

echo "🏁 Starting Hardened MLOps Pipeline PoC..."

# Step 1: Train model
python3 ml/train.py || exit 1

# Step 2: Run scanners
bash scanners/check_secrets.sh || exit 1
bash scanners/scan_deps.sh || exit 1
python3 scanners/model_checker.py || exit 1

# Step 3: Gatekeeper decision
bash gatekeeper/validate_pipeline.sh
