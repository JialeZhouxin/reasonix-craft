---
name: md-to-styled-html
description: Convert markdown to styled HTML using awesome-design-md styles, KaTeX math, sidebar nav
---

# Markdown to Styled HTML

## Quick start

1. Read the markdown file to understand content type (academic tutorial, API docs, course notes)
2. Locate awesome-design-md style library (see below)
3. Scan 3-5 candidate DESIGN.md files, pick best match
4. Generate single-file HTML with KaTeX for math, responsive layout, sidebar nav
5. Write to same directory as source .md file

## Locate style library

Check in order:
- User-provided path
- `./design-md/` or `./awesome-design-md/` in cwd
- `~/.agents/skills/awesome-design-md/` or similar
- Ask user to clone from `https://github.com/VoltAgent/awesome-design-md`

Use `ls design-md/` to list available styles. Use `head -20 design-md/<style>/DESIGN.md` to preview.

## Style matching

Read the markdown first. Then match content to style:

| Content type | Good matches | Avoid |
|---|---|---|
| Academic tutorial, long-form teaching | WIRED, Notion, IBM | Binance, Ferrari, Stripe |
| Developer docs, API reference | Mintlify, IBM, Expo | Apple, Nike, Airbnb |
| Technical blog, engineering notes | Cursor, Vercel, Warp | Mastercard, Starbucks |
| Course notes with code | Cursor, Mintlify, Supabase | Lamborghini, Bugatti |

Read full DESIGN.md of top 2 candidates. Present recommendation with 1-sentence reason. Wait for user confirmation.

## HTML structure

Single file, no external CSS/JS dependencies except:
- Google Fonts (load via `<link>`)
- KaTeX CSS+JS (load via CDN `<link>` + `<script defer>`)

Required sections:
- `<head>` with meta charset, viewport, cache-control, title
- Fixed sidebar with hierarchical nav (h1/h2/h3 links)
- Main content: masthead (category + title + meta) → sections → appendix → footer
- KaTeX auto-render on DOMContentLoaded
- Active nav highlighting on scroll

## Typography mapping

Map DESIGN.md tokens to available fonts:
- Display/hero: Playfair Display → WiredDisplay, NotionSerif
- Body serif: Lora → BreveText, Tiempos
- Structure sans: Inter → Apercu, Geist, Plex Sans
- Code/mono: JetBrains Mono → Geist Mono, Plex Mono

## Formula handling

Use KaTeX `renderMathInElement` with delimiters:
- `$$...$$` for display math (centered, numbered optional)
- `$...$` for inline math

Ensure display math has blank lines before/after. Wrap in `<p>` only for inline.

## Tables

Use hairline borders (`1px solid #e0e0e0`), header with bottom border (`2px solid #000`), hover state on rows. No vertical borders.

## Responsive

- Desktop: sidebar fixed 280px, main content max-width 800px
- Mobile (<1024px): sidebar hidden, full-width content
- Print: hide sidebar, black links

## Bug prevention

- Always blank line before/after `$$` blocks
- Escape backslashes in Python strings when writing HTML
- Verify with `read` after `write` or `edit`
- Add `<meta http-equiv="Cache-Control" content="no-cache">` to prevent stale renders during iteration
- **表格内 LaTeX 不能出现裸 `|`**：用 `\vert`（单竖线）、`\lVert`/`\rVert`（双竖线/范数）代替 `|` 和 `\|`，避免 pipe 表解析器误判为列分隔符。Pipe 表解析采用两阶段检测：`| 表头 |` + 下一行 `|---|` 才进入表模式，跳过分隔行，遇到非 `|` 行才关闭。
