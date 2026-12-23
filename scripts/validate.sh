#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for f in README.md LICENSE CONTRIBUTING.md SECURITY.md docs/quickstart.md docs/evidence.md docs/troubleshooting.md scripts/smoke-test.sh; do
  test -s "$f" || { echo "FAIL: missing $f" >&2; exit 1; }
done
bash -n scripts/smoke-test.sh
bash -n scripts/validate.sh
echo "PASS: required files and shell syntax"
