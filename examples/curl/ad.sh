#!/usr/bin/env bash
# Index Oglasi Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/indexhr/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.index.hr/oglasi/nekretnine/prodaja-kuca/oglas/kuca-imanje-knezevi-vinogradi/7515912
