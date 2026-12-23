#!/usr/bin/env bash
set -euo pipefail
status=$(curl --silent --show-error --max-time 15 --output /dev/null --write-out '%{http_code}' http://127.0.0.1:18080/)
if [ "$status" != "200" ]; then
  echo "FAIL: expected HTTP 200, received $status" >&2
  exit 1
fi
echo "PASS: HTTP 200"
