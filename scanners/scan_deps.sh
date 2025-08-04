#!/bin/bash
mkdir -p output

echo "📦 Generating SBOM..."
syft . -o syft-json > output/sbom.json

echo "🛡️ Scanning SBOM with Trivy..."
trivy sbom output/sbom.json --format json --output output/cve-report.json
