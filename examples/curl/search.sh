#!/usr/bin/env bash
# Index Oglasi Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/indexhr/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.index.hr/oglasi/nekretnine/prodaja-stanova/gid/1
