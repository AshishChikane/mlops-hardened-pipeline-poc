#!/bin/bash
mkdir -p output
touch output/secrets.json

# Requires gitleaks: brew install gitleaks OR download from https://github.com/gitleaks/gitleaks
if ! command -v gitleaks &> /dev/null; then
  echo "❌ Gitleaks is not installed."
  exit 1
fi

echo "🔍 Running Gitleaks scan..."
gitleaks detect --source . --report-format json --report-path output/secrets.json
