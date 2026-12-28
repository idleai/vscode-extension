#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if (( $# > 1 )) || [[ $# == 1 && $1 != --tests && $1 != --package ]]; then
    echo "Usage: $0 [--tests|--package]" >&2
    exit 2
fi
source scripts/released-dependencies.sh

if [[ ${1:-} != --package ]]; then
    bash scripts/lint.sh
    cargo build --workspace --locked
    npm test
fi
if [[ ${1:-} != --tests ]]; then
    npm run package
    node scripts/smoke-package.cjs idle.vsix
fi
