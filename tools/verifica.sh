#!/usr/bin/env bash
# Esegue i test con l'ambiente del progetto e produce un esito compatto.
# Uso: tools/verifica.sh [argomenti pytest, es. tests/music -k bass]

set -u

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT" || exit 1

if [ -x "$ROOT/.venv/bin/python" ]; then
    PYTHON="$ROOT/.venv/bin/python"
elif command -v python3 >/dev/null 2>&1; then
    PYTHON="$(command -v python3)"
else
    echo "Python 3 non trovato."
    echo "Creare l'ambiente con: python3 -m venv .venv"
    exit 127
fi

if ! "$PYTHON" -c "import pytest" >/dev/null 2>&1; then
    echo "pytest non installato nell'ambiente Python selezionato."
    echo "Installare con: $PYTHON -m pip install -e '.[dev]'"
    exit 127
fi

set -o pipefail
"$PYTHON" -m pytest -o addopts='' --tb=short --no-header -q -x "$@" 2>&1 | tail -n 40
