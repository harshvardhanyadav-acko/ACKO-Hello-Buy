#!/bin/sh
# Run ACKO Hello-Buy dev server (uses local Node.js if present)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE_NODE="${SCRIPT_DIR}/../node-install/node/bin"
if [ -x "${WORKSPACE_NODE}/node" ]; then
  export PATH="${WORKSPACE_NODE}:$PATH"
fi
cd "$SCRIPT_DIR"
if ! command -v npm >/dev/null 2>&1; then
  echo "Node.js/npm not found. Install from https://nodejs.org (LTS) or run: nvm install 18"
  exit 1
fi
npm install
npm run dev
