#!/usr/bin/env bash
# Bring a Trailer Lot API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./lot.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/bringatrailer/lot" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://bringatrailer.com/listing/2017-porsche-cayenne-25/
