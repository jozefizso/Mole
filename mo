#!/bin/bash
# Lightweight alias to run Mole via `mo`

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
case "$(uname -s)" in
    MINGW* | MSYS* | CYGWIN*)
        exec powershell.exe -ExecutionPolicy Bypass -File "$SCRIPT_DIR/mole.ps1" "$@"
        ;;
esac
exec "$SCRIPT_DIR/mole" "$@"
