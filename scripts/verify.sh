#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
python3 verification/check.py
lake --no-cache build
lake --no-cache build Solution
mkdir -p .lake/release-verification
log=$(mktemp .lake/release-verification/axioms.XXXXXXXX.log)
lake --no-cache env lean verification/Check.lean > "$log" 2>&1
python3 verification/check.py --axiom-log "$log"
printf 'Axiom evidence %s\n' "$log"
