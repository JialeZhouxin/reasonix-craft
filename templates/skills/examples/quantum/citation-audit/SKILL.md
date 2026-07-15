---
name: citation-audit
description: Automated citation integrity audit: find orphan/unused refs, fix gaps, regenerate HTML
---

# citation-audit

Run automated citation audit on a markdown analysis file, fix gaps, and regenerate HTML.

## Process

1. Run `gen_sidebar.py <file> --audit` to get automated report
2. Parse the report for `orphan_refs` (used in body but missing from Reference) and `unused_refs` (defined in Reference but never used in body)
3. For each orphan_ref: locate where `[citation:N]` is used in the body, add the corresponding reference entry in the Reference section
4. For each unused_ref: check if the citation should be removed from Reference or if body text should use it
5. Re-run audit to verify fix
6. Update HTML: `gen_sidebar.py --ref-html > ref.html`, paste Reference section into HTML
7. If body citations were added, use `gen_sidebar.py --body-links` to regenerate full body HTML

## Rules

- Every `[citation:N]` in body MUST have a matching `[citation:N]` line in Reference
- Every `[citation:N]` in Reference MUST be used at least once in body
- Reference entries must follow format: `[citation:N] Author. Title. Journal Vol, Pages (Year). DOI:xxx`
- After fixing, re-run audit to confirm zero orphan_refs and zero unused_refs
- Log all changes in the audit record section at bottom of document

## When to use

Use after writing any new section that adds `[citation:N]` references, or when user reports citation errors.
