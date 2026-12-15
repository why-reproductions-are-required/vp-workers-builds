#!/bin/sh
set -eu

if [ -e node_modules ]; then
  echo "Expected a clean checkout. Set SKIP_DEPENDENCY_INSTALL=1 in Workers Builds." >&2
  exit 1
fi

echo "Before dependency installation (no node_modules)"
command -v vp || { echo "vp is missing from PATH" >&2; exit 1; }
vp --version

vp install --frozen-lockfile && vp run build
