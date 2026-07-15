#!/usr/bin/env bash
# Copy reasonix-craft skill templates into Reasonix skill dirs.
# Does NOT touch config.toml, .env, or AGENTS.md.
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: install-skills.sh --target global|project --set quantum|global|all [options]

Options:
  --target global|project   Install destination class (required)
  --set quantum|global|all  Which template set (required)
  --project-root PATH       Project root when --target project (default: cwd)
  --dest PATH               Override destination skills directory
  --dry-run                 Print actions only
  -h, --help                Show help

Examples:
  ./scripts/install-skills.sh --target project --set quantum
  ./scripts/install-skills.sh --target global --set quantum
  ./scripts/install-skills.sh --target global --set global --dry-run
USAGE
}

TARGET=""
SET=""
PROJECT_ROOT="$(pwd)"
DEST_OVERRIDE=""
DRY_RUN=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="${2:-}"; shift 2 ;;
    --set) SET="${2:-}"; shift 2 ;;
    --project-root) PROJECT_ROOT="${2:-}"; shift 2 ;;
    --dest) DEST_OVERRIDE="${2:-}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown arg: $1" >&2; usage; exit 1 ;;
  esac
done

if [[ -z "$TARGET" || -z "$SET" ]]; then
  usage
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC_BASE="$ROOT/templates/skills"

resolve_src() {
  case "$1" in
    quantum) echo "$SRC_BASE/examples/quantum" ;;
    global) echo "$SRC_BASE/global" ;;
    *) echo "Unknown set: $1" >&2; exit 1 ;;
  esac
}

resolve_dest() {
  if [[ -n "$DEST_OVERRIDE" ]]; then
    echo "$DEST_OVERRIDE"
    return
  fi
  case "$TARGET" in
    global)
      if [[ -n "${USERPROFILE:-}" ]]; then
        echo "$USERPROFILE/.reasonix/skills"
      else
        echo "$HOME/.reasonix/skills"
      fi
      ;;
    project)
      echo "$PROJECT_ROOT/.reasonix/skills"
      ;;
    *)
      echo "Unknown target: $TARGET" >&2
      exit 1
      ;;
  esac
}

copy_set() {
  local set_name="$1"
  local src dest
  src="$(resolve_src "$set_name")"
  dest="$(resolve_dest)"

  if [[ ! -d "$src" ]]; then
    echo "Missing source: $src" >&2
    exit 1
  fi

  echo "Set: $set_name"
  echo "  from: $src"
  echo "  to:   $dest"

  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "  (dry-run) would copy skill dirs"
    find "$src" -mindepth 1 -maxdepth 1 -type d ! -name '.*' -printf '  - %f\n' 2>/dev/null \
      || find "$src" -mindepth 1 -maxdepth 1 -type d | while read -r d; do echo "  - $(basename "$d")"; done
    return
  fi

  mkdir -p "$dest"
  local count=0
  for d in "$src"/*; do
    [[ -d "$d" ]] || continue
    local name
    name="$(basename "$d")"
    [[ "$name" == "README.md" ]] && continue
    # skip if not a skill dir (no SKILL.md) but still copy known trees
    rm -rf "$dest/$name"
    cp -R "$d" "$dest/$name"
    echo "  + $name"
    count=$((count + 1))
  done
  if [[ "$count" -eq 0 ]]; then
    echo "  (no skill directories under $src — ok for empty global placeholder)"
  fi
}

case "$SET" in
  all)
    copy_set global
    copy_set quantum
    ;;
  quantum|global)
    copy_set "$SET"
    ;;
  *)
    echo "Unknown --set: $SET" >&2
    usage
    exit 1
    ;;
esac

echo "Done. Rules/MCP still need manual merge — see scripts/install.md"
