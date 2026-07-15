---
name: init-three-tier-doc
description: Initialize 3-tier doc structure for a new quantum company: analysis + principles + engineering
---

# init-three-tier-doc

Initialize the three-layer document structure for a new quantum computing company/technology route.

## Structure

For each company, create three files under `{route}/teams/{company}/`:

```
{route}/teams/{company}/
├── analysis.md          # 科学论文深挖 — paper-by-paper deep dive
├── principles.md        # 物理原理链 — bottom-up physical mechanism chain
└── {company}-analysis.md # 工程可行性评估 — supply chain, cost, competition
```

## analysis.md skeleton

```markdown
---
title: "{Company} 技术论文深度分析"
route: {route}
team: {company}
last_updated: {date}
---

# {Company} 技术论文深度分析

## 目录

## 1. 概述

## 2. 论文一：{Title}

### 核心成果
### 关键技术参数
### 意义与局限

## Reference

[ citation:1] ...
```

## principles.md skeleton

Trace the physical mechanism chain from fundamental physics to engineered system:

1. Core physical effect (e.g., SFWM, PDC, DOPO)
2. Material platform (SiN, TFLN, PPLN, SiO₂)
3. Device implementation (micro-ring, waveguide, MZI)
4. System integration (chip-level, module-level)
5. Key formulas and parameter relationships

Each step should answer: "what physical principle enables the next?"

## *-analysis.md skeleton

Cover seven dimensions:
1. Company overview and funding
2. Technology roadmap
3. Chip materials and process
4. Architecture design
5. System performance metrics
6. Supply chain and ecosystem
7. Cost and yield analysis
8. Feasibility assessment (TRL table)

## Rules

- All files must follow AGENTS.md citation rules: `[citation:N]` for every factual claim
- Use `⚠️ 推测` for all uncertain information
- Include YAML frontmatter with `title`, `route`, `team`, `last_updated`
- Use `[[wikilink]]` to cross-reference related entities
- Reference section at the bottom with DOIs
