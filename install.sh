#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="${SCRIPT_DIR}/dashboard"
TARGET="${HOME}/.local/bin/dashboard"

if [[ ! -f "$SOURCE" ]]; then
  printf 'No se encuentra el script fuente: %s\n' "$SOURCE" >&2
  exit 1
fi

mkdir -p "$(dirname -- "$TARGET")"

if [[ -e "$TARGET" ]]; then
  backup="${TARGET}.backup.$(date +%Y%m%d-%H%M%S)"
  cp "$TARGET" "$backup"
  printf 'Backup creado: %s\n' "$backup"
fi

install -m 755 "$SOURCE" "$TARGET"
printf 'Instalado: %s\n' "$TARGET"
