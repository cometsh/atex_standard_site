#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

mkdir -p ./tmp
mix atex.lexicons.resolve \
  site.standard.publication \
  site.standard.document \
  site.standard.graph.subscription \
  site.standard.theme.basic \
  site.standard.theme.color
mix atex.lexicons ./lexicons/**/*.json
rm -rf ./lexicons
