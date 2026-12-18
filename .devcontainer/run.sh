#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if ! command -v uv >/dev/null; then
  python3 -m venv .devcontainer/.venv
  .devcontainer/.venv/bin/python -m pip install uv==0.13.9
  export PATH="$PWD/.devcontainer/.venv/bin:$PATH"
fi
# Run the checkout directly. Only install dependencies from the lockfile.
export UV_HTTP_TIMEOUT=120 UV_HTTP_RETRIES=5 UV_LINK_MODE=copy
uv sync --locked --no-install-project
export DOCULENS_RETRIEVAL_MODE=lexical
exec .venv/bin/python -m uvicorn app.main:app --host 127.0.0.1 --port 8010
