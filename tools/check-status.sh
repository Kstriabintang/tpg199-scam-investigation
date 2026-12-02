#!/usr/bin/env bash
# Passive status check for the PG / tpg199.com indicators.
# Reads public data only: DNS, one HTTP request per host, the app bundle hash,
# Komdigi TrustPositif and Google Safe Browsing transparency status.
# Usage: bash tools/check-status.sh            (macOS, Linux, Windows via WSL or Git Bash)
# Needs: curl, dig (bind-utils / dnsutils), python3
set -u

DOMAINS="tpg199.com tpg01.com pgapi.vip pgjob.net pg-mr.com thepalateglobal.com pgapp01.vip sfefsege88.shop palateglobal88.com pg-palate.com tpg120.com pg-palateglobal.com pg-appa.com atrclll.net pgapp.work oursupingyou.cc"
BUNDLE_URL="https://tpg199.com/static/js/index.82aae029.js"
BUNDLE_SHA="c98671cb82ad9f9fab1631a25e9145e36823bfcc8d3e0cb75891811d665a230b"
UA="Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36"

sha256() { if command -v sha256sum >/dev/null; then sha256sum | cut -d' ' -f1; else shasum -a 256 | cut -d' ' -f1; fi; }

printf "PG / tpg199.com status check, %s UTC\n\n" "$(date -u +%Y-%m-%d\ %H:%M)"
printf "%-22s %-10s %-6s %-22s %-14s %s\n" "domain" "NS" "HTTP" "first A record" "TrustPositif" "Safe Browsing"
for d in $DOMAINS; do
  ns=$(dig +short NS "$d" 2>/dev/null | head -1 | sed 's/\.$//;s/\.ns\.cloudflare\.com/(cf)/')
  a=$(dig +short "$d" 2>/dev/null | grep -E '^[0-9.]+$' | head -1)
  code=$(curl -s -o /dev/null -m 15 -A "$UA" -w "%{http_code}" "https://$d/" 2>/dev/null)
  tp=$(curl -s -m 15 -X POST -d "name=$d" "https://trustpositif.komdigi.go.id/Rest_server/getrecordsname_home" 2>/dev/null \
       | python3 -c 'import json,sys
try:
    v=json.load(sys.stdin).get("values",[]); print(v[0].get("Status","?") if v else "?")
except Exception: print("?")')
  sb=$(curl -s -m 15 "https://transparencyreport.google.com/transparencyreport/api/v3/safebrowsing/status?site=$d" 2>/dev/null \
       | tail -1 | python3 -c 'import json,sys
try:
    a=json.loads(sys.stdin.read())[0]; flags=a[2:6]
    print("FLAGGED" if any(flags) else ("not flagged" if a[1]==1 else "status "+str(a[1])))
except Exception: print("?")')
  printf "%-22s %-10s %-6s %-22s %-14s %s\n" "$d" "${ns:--}" "${code:--}" "${a:-none}" "$tp" "$sb"
done

echo
got=$(curl -s -m 30 -A "$UA" "$BUNDLE_URL" | sha256)
if [ "$got" = "$BUNDLE_SHA" ]; then echo "app bundle: unchanged ($BUNDLE_SHA)";
elif [ "$got" = "$(printf '' | sha256)" ]; then echo "app bundle: not served (site down or blocked)";
else echo "app bundle: CHANGED, now $got"; fi

iframe=$(curl -s -m 15 -A "$UA" https://tpg199.com/ | grep -o 'id=__c2frame src=[^ ]*' | head -1)
echo "hidden iframe on tpg199.com: ${iframe:-not present}"
