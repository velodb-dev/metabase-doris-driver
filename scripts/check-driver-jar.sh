#!/usr/bin/env bash
set -euo pipefail

artifact="${1:-target/doris.metabase-driver.jar}"
entries="$(jar tf "$artifact")"
for entry in metabase-plugin.yaml metabase/driver/doris.clj META-INF/LICENSE.txt META-INF/NOTICE.txt; do
  if ! grep -Fxq -- "$entry" <<< "$entries"; then
    echo "Missing required entry in $artifact: $entry" >&2
    exit 1
  fi
done
