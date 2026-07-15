#!/bin/bash
# Batch download arXiv papers and extract text.
# Usage: ./batch-download.sh < papers.txt
#   papers.txt: one arXiv ID per line, e.g.:
#     2512.07182
#     2602.19114
#
# Output:
#   ./papers/<ID>.pdf
#   ./papers/<ID>.txt  (pdftotext output)
#   ./papers/papers_index.json  (metadata index)

set -euo pipefail

OUTDIR="${1:-./papers}"
mkdir -p "$OUTDIR"
INDEX="$OUTDIR/papers_index.json"

echo '[' > "$INDEX"
first=true

while IFS= read -r id; do
  [[ -z "$id" || "$id" =~ ^# ]] && continue
  id="$(echo "$id" | xargs)"  # trim whitespace

  echo "=== Downloading arXiv:$id ==="
  pdf="$OUTDIR/$id.pdf"
  txt="$OUTDIR/$id.txt"

  # Download PDF
  if [[ ! -f "$pdf" ]]; then
    curl -sL "https://arxiv.org/pdf/${id}" -o "$pdf"
    echo "  -> $pdf ($(wc -c < "$pdf") bytes)"
  else
    echo "  (cached) $pdf"
  fi

  # Extract text
  if [[ ! -f "$txt" ]]; then
    if command -v pdftotext &>/dev/null; then
      pdftotext -layout "$pdf" "$txt"
      echo "  -> $txt ($(wc -l < "$txt") lines)"
    else
      echo "  WARNING: pdftotext not found; skip text extraction"
    fi
  else
    echo "  (cached) $txt"
  fi

  # Get metadata from arXiv OAI API
  title=$(curl -sL "https://export.arxiv.org/api/query?id_list=${id}" \
    | grep -oP '<title>\K[^<]+' | head -1 | sed 's/^ *//')
  echo "  Title: $title"

  # Append to JSON index
  if [[ "$first" == true ]]; then
    first=false
  else
    echo "," >> "$INDEX"
  fi
  echo "  {\"id\": \"$id\", \"title\": \"$(echo "$title" | sed 's/"/\\"/g')\", \"pdf\": \"$pdf\", \"txt\": \"$txt\"}" >> "$INDEX"

done

echo ']' >> "$INDEX"
echo "=== Done. Index: $INDEX ==="
