---
name: cross-route-comparison
description: Generate structured cross-company comparison tables from existing analysis docs
---

# cross-route-comparison

Generate structured cross-company comparison from existing analysis documents.

## When to use

When the user asks "how does X compare to Y", or when creating a summary across multiple technology routes.

## Process

1. Read `{company}-analysis.md` (or `omega-analysis.md`) for each target company
2. Extract structured data across these dimensions:

| Dimension | What to extract |
|-----------|----------------|
| Chip platform | Material (SiN/SOI/TFLN/PPLN), foundry, node |
| Encoding | DV (single-photon), CV (squeezed states), CIM (amplitude) |
| Architecture | FBQC, GKP cluster, time-multiplexed, MZI mesh |
| Key metric | Fidelity, loss, photon count, squeezing level |
| Cooling | Cryostat type, temperature, power |
| TRL | Component-level TRL, system-level TRL |
| Funding | Total raised, valuation, government support |
| Supply chain | Foundry partners, key suppliers |
| Risk | Top 3 risks per company |

3. Produce comparison table and brief analysis

## Output format

### Overview table
```markdown
| Dimension | Company A | Company B | Company C |
|-----------|----------|----------|----------|
| Chip platform | ... | ... | ... |
```

### Key differentiators
- Bullet list of what makes each company's approach distinct

### Cross-cutting observations
- Commonalities across all routes (e.g., all use SiN waveguides)
- Key engineering tradeoffs (e.g., BTO vs TFLN, DV vs CV)

## Rules

- Every cell value must have `[citation:N]` to the source company's analysis document
- Use `⚠️ 推测` when the source data is itself marked as speculative
- Do NOT make claims that aren't in the source documents — this is a synthesis, not new research
