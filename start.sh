#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Include the default uv installation directory in case the shell PATH hasn't been refreshed
export PATH="$HOME/.local/bin:$PATH"

if ! command -v uv >/dev/null 2>&1; then
    echo "Error: 'uv' is not installed." >&2
    echo "" >&2
    echo "Install uv on macOS/Linux with:" >&2
    echo "  curl -LsSf https://astral.sh/uv/install.sh | sh" >&2
    echo "Or via Homebrew:" >&2
    echo "  brew install uv" >&2
    exit 1
fi

if [ ! -d ".venv" ]; then
    echo "First run detected: uv will download Python and dependencies (several GB, including PyTorch)."
fi

echo "Starting PromptMe at http://127.0.0.1:5000 ..."
exec uv run python main.py
