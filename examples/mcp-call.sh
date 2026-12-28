#!/usr/bin/env bash
set -euo pipefail
curl -sS -X POST "https://spectoshop.com/mcp" \
  -H "Content-Type: application/json" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "tools/call",
    "params": {
      "name": "search_us_shops",
      "arguments": { "process": "LPBF", "itar": true }
    }
  }' | jq .
