---
name: html-sync-from-md
description: Sync WIRED HTML from markdown: regenerate sidebar, references, and body links
---

# html-sync-from-md

Sync WIRED-style HTML from markdown source after content changes.

## Prerequisites

- `scripts/gen_sidebar.py` exists in project
- `markdown-it-py` installed (`uv pip install markdown-it-py`)

## Process

### 1. Sidebar nav
```bash
python scripts/gen_sidebar.py <file>.md > sidebar.html
```
Replace `<nav id="nav">...</nav>` in the HTML file with the generated output.

### 2. Reference section
```bash
python scripts/gen_sidebar.py <file>.md --ref-html > ref.html
```
Replace `<ol class="refs">...</ol>` or the entire Reference section.

### 3. Full body (optional)
```bash
python scripts/gen_sidebar.py <file>.md --body-links > body.html
```
Use when you need the entire document body regenerated. Usually only needed when many citations changed.

### 4. Verify
Check:
- Sidebar entry count = number of `## ` headings (skip TOC/Reference/Appendix)
- Each `href="#...` in sidebar has matching `id="..."` in the document
- Reference anchors `id="ref-cN"` match citation links `<a href="#ref-cN">`

## Triggers

Run after every markdown change that affects:
- Section headings (add/remove/rename → sidebar change)
- Reference section (add/remove citations → ref-html change)
- Body text with citations (→ body-links change)

## Notes

- Markdown is the authoritative source. Never edit HTML directly for content.
- For hand-tuned styling (custom CSS classes, special formatting), keep a diff of what was manually modified after script generation.
