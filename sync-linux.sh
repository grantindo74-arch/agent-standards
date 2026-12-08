#!/usr/bin/env bash
# Syncs the master AGENTS.md in this repo to Linux/macOS global config paths
# for Antigravity and Claude Code, then verifies SHA-256 checksums.
# Usage: ./sync-linux.sh [--copy]

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$REPO_DIR/AGENTS.md"
MODE="symlink"

if [[ "${1:-}" == "--copy" ]]; then
  MODE="copy"
elif [[ -n "${1:-}" ]]; then
  echo "Unknown option: $1" >&2
  echo "Usage: $0 [--copy]" >&2
  exit 1
fi

if [[ ! -f "$SOURCE" ]]; then
  echo "Master file not found: $SOURCE" >&2
  exit 1
fi

hash_file() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print $1}'
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print $1}'
  else
    echo "Neither sha256sum nor shasum found." >&2
    exit 1
  fi
}

TARGETS=(
  "$HOME/.gemini/config/AGENTS.md"
  "$HOME/.claude/CLAUDE.md"
)

SOURCE_HASH="$(hash_file "$SOURCE")"
echo "Mode   : $MODE"
echo "Source : $SOURCE"
echo "SHA-256: $SOURCE_HASH"
echo ""

for TARGET in "${TARGETS[@]}"; do
  mkdir -p "$(dirname "$TARGET")"
  if [[ "$MODE" == "copy" ]]; then
    cp -f "$SOURCE" "$TARGET"
  else
    ln -sf "$SOURCE" "$TARGET"
  fi

  TARGET_HASH="$(hash_file "$TARGET")"
  echo "Target : $TARGET"
  echo "SHA-256: $TARGET_HASH"

  if [[ "$TARGET_HASH" != "$SOURCE_HASH" ]]; then
    echo "STATUS : MISMATCH" >&2
    exit 1
  fi
  echo "STATUS : OK (matches source)"
  echo ""
done

echo "Linux/macOS global agent rules synced and verified."
