#!/usr/bin/env bash
# Storia Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/storia/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.storia.ro/ro/oferta/apartament-2-camere-militari-residence-comision-50-IDJA5q
