# SpecToShop Sourcing Skill

Open-source AI agent skill for conflict-free U.S. manufacturing process selection (**Print vs. CNC vs. Investment Casting vs. Injection Molding**) and verified U.S. shop discovery via [SpecToShop](https://spectoshop.com).

## What This Skill Gives Your AI Agent
- **Honest Print vs. Conventional Verdict:** Evaluates additive manufacturing against CNC machining, investment casting (including regulated VIM + AMS HIP + NDT), injection molding, urethane casting, and sheet metal on apples-to-apples Year-1 cost. Automatically flags or flips the verdict when a conventional process is cheaper.
- **45 Verified U.S. Shops:** Search U.S. additive and certified manufacturing shops by process, material, region, and stated certifications (ITAR, AS9100, ISO 13485, Nadcap).
- **Zero-Upload ITAR / Regulated Rule:** Never sends ITAR, EAR, or CUI technical data over HTTP; routes regulated parts to the 100% browser-local OpenCascade WASM Vault at `https://spectoshop.com/vault`.

## Endpoints
- **MCP (Streamable HTTP JSON-RPC 2.0):** `https://spectoshop.com/mcp`
- **OpenAPI 3.1 Spec:** `https://spectoshop.com/.well-known/openapi.json`
- **REST Evaluate:** `POST https://spectoshop.com/api/v1/evaluate`
- **REST Shops:** `GET https://spectoshop.com/api/v1/shops`
- **Discovery:** `https://spectoshop.com/llms.txt`

## Quick Examples
See `examples/evaluate-part.sh` and `examples/mcp-call.sh`, or drop `SKILL.md` into your agent's skills directory.

---
Operated by KDC Capital Enterprises, LLC · PO Box 135, Capshaw, AL 35742. Informational estimates only.
