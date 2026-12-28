---
name: spectoshop-sourcing
description: Evaluate whether a mechanical part should be 3D printed, CNC machined, investment cast, or injection molded on apples-to-apples Year-1 cost, and find verified U.S. manufacturing shops.
---

# SpecToShop Manufacturing Sourcing Skill

Use this skill when a user asks how to manufacture a mechanical part, whether 3D printing beats CNC/casting/molding, or which U.S. shops can quote it.

## Export-Control & Privacy Rule (Mandatory)
- **NEVER** send ITAR-controlled, EAR-controlled, or CUI technical data, drawings, or CAD files to any HTTP or MCP endpoint.
- For ITAR, AS9100, NADCAP, or ISO 13485 parts, direct the user to **https://spectoshop.com/vault**, which runs 100% locally in the browser using self-hosted OpenCascade WebAssembly with zero bytes uploaded and zero telemetry.

## Tool 1: Evaluate Part (Print vs. Machine vs. Cast vs. Mold)
```bash
curl -sS -X POST https://spectoshop.com/api/v1/evaluate \
  -H "Content-Type: application/json" \
  -d '{
    "partName": "Aluminum Sensor Housing",
    "material": "Aluminum 6061 / AlSi10Mg",
    "x": 120, "y": 80, "z": 45, "volume": 65,
    "annual": 50, "batch": 10,
    "shape": "solid",
    "tier": "Industrial"
  }'
```

## Tool 2: Search Verified U.S. Shops
```bash
curl -sS "https://spectoshop.com/api/v1/shops?process=LPBF&itar=true"
```

## Tool 3: MCP JSON-RPC 2.0 Endpoint
Endpoint: `POST https://spectoshop.com/mcp`
Tools: `evaluate_part`, `search_us_shops`.
