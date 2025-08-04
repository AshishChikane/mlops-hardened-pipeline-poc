#!/bin/bash

echo "🚦 Validating pipeline security results..."

fail=0

# Check secrets
if grep -q '"Leaks": \[[^]]\]' output/secrets.json; then
  echo "❌ Secrets found in code!"
  fail=1
fi

# Check CVEs
if grep -q '"Severity": "CRITICAL"' output/cve-report.json; then
  echo "❌ Critical CVEs detected!"
  fail=1
fi

# Check model
if ! grep -q '"model_valid": true' output/model-check.json; then
  echo "❌ Model is invalid or corrupted!"
  fail=1
fi

if [ $fail -eq 1 ]; then
  echo "🚫 Pipeline hardening checks failed."
  exit 1
else
  echo "✅ All pipeline checks passed. Proceeding to deployment."
fi
