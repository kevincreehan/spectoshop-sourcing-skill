#!/usr/bin/env bash
set -euo pipefail
curl -sS -X POST "https://spectoshop.com/api/v1/evaluate" \
  -H "Content-Type: application/json" \
  -d '{
    "partName": "Nylon 12 Actuator Cover",
    "material": "Nylon 12",
    "x": 95, "y": 70, "z": 35, "volume": 42,
    "annual": 500, "batch": 100,
    "shape": "organic",
    "tier": "Industrial"
  }' | jq .
