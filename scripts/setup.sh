#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required: https://brew.sh" >&2
  exit 1
fi

brew install fheroes2
fheroes2-install-demo

echo "Installed fheroes2 and demo data."
echo "Launch with: open -a fheroes2"
