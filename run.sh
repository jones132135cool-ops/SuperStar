#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PYTHON="${PYTHON:-python3}"
VENV_DIR="$ROOT_DIR/.venv"

if ! command -v "$PYTHON" >/dev/null 2>&1; then
    echo "未找到 Python 命令：$PYTHON" >&2
    exit 127
fi

if [[ ! -x "$VENV_DIR/bin/python" ]]; then
    "$PYTHON" -m venv "$VENV_DIR"
fi

"$VENV_DIR/bin/python" -m pip install -r "$ROOT_DIR/requirements.txt"
exec "$VENV_DIR/bin/python" "$ROOT_DIR/main.py" "$@"
