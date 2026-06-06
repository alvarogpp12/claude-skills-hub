#!/usr/bin/env bash
# sync-all.sh — actualiza todos los submódulos con sus repos origen

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

echo "→ Sincronizando submódulos..."
git submodule update --remote --merge

echo "✓ Todos los submódulos actualizados."
