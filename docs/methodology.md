# Methodology, ethics and limits

[← back to README](../README.md) · [← takedown log](takedown-log.md)

## Scope

One question: is `tpg199.com` a scam, and who hosts it, so that the right parties can take it down? The investigation stayed **passive**: it looked only at what any visitor, or any public registry, can see.

## What was done

| Step | Tools | Output |
|---|---|---|
| Capture the web app as an anonymous mobile visitor | Chromium via Playwright (Android UA, 390×844), `curl` | screenshots, `index.html`, bundles, request log |
| Read the code | `grep`, Python | strings with byte offsets, 64 routes, API base URL |
| Call the public API the page calls anyway | `curl -X POST`, same endpoints and no credentials | JSON captures in [`evidence/api/`](../evidence/api/) |
| Registry data | `whois`, RDAP, Colorado open data (`data.colorado.gov`) | [`evidence/dns-whois/`](../evidence/dns-whois/) |
| DNS and hosting | `dig`, response headers, `ipinfo`, certificate transparency (crt.sh), passive DNS (Mnemonic), `check-host.net` | [infrastructure](infrastructure.md) |
| Hidden iframe | `curl` with browser-like headers; static decoding of base64 and XOR layers in Python | loader excerpts, trait comparison |
| Literature | Google GTIG and cside write-ups on Coruna | [comparison](technical-analysis.md#comparison-with-coruna) |
| Company registers | Colorado open data (entity record and transaction history); Indonesia's Ministry of Law AHU e-service, for the decree the scheme itself publishes | company-level facts in [scheme](scheme.md#how-it-looks-legitimate) |
| Employee handbook | two PDFs linked from `pg-palate.com`, read as rendered page images, never opened in a reader with scripts enabled; withheld, hashes in [`evidence/WITHHELD_SHA256.txt`](../evidence/WITHHELD_SHA256.txt) | guarantee table in [scheme](scheme.md#grades-and-rewards) |
| Third-party records | urlscan.io public search API and public result pages (summary and screenshot only; result JSON needs a login and was not read); Wayback Machine availability API and CDX; Wayback "Save Page Now" for the scheme's public URLs | [independent records](infrastructure.md#independent-records) |
| Integrity | SHA-256 of every captured file, UTC capture times | [`evidence/SHA256SUMS.txt`](../evidence/SHA256SUMS.txt) |

## What was not done

- No account was registered and no login, top-up or form submission was made on the scam's services.
- No port scanning, directory brute-forcing, vulnerability testing or load of any kind.
- The iframe loader was not executed, and its exploit stages were not requested. One side effect is noted: saving `tpg199.com` to the Wayback Machine made the archive's own browser load the page, and the archive stored the loader page ([details](infrastructure.md#wayback-machine-snapshots)).
- No attempt was made to identify individuals behind the operation beyond checking the scheme's own published registration documents against public registers. Names found there are redacted.

## Redaction policy

| Material | Treatment |
|---|---|
| Any participant or victim | not included; this case began with someone close to the author, who is not identified |
| Masked phone numbers / usernames in API data | masked further (`******xxxxx`) in published copies |
| Names of individuals in the scam's documents (a "CEO", an Indonesian "person in charge", a decree founder) | redacted; they may be nominees or people whose names were borrowed |
| Group photo of people in "About PG" | pixelated |
| QR codes in promo images | pixelated |
| Real brands (Cloudflare, Google Play, TripAdvisor, food platforms) | shown as impersonated, never as participants |
| Full app bundle, full iframe loader, unredacted originals | withheld; hashes published; originals kept for the authorities |

## Limits

- The web/API origin behind Cloudflare is unknown.
- `sfefsege88.shop` registration data was rate-limited on 2 December and read later the same day from the GMO Registry RDAP (Gname, registered 2026-10-19).
- The link between the sibling sites and `sfefsege88.shop` first rested on urlscan's search index and screenshots (the scans' request lists were not read). On 3 December it was confirmed by fetching the pages' HTML ([details](infrastructure.md#independent-records)).
- The Coruna link is a **match to published descriptions**, not a sample-to-sample comparison and not proof of any infection.
- Promises, prices and events change daily; the captures are a snapshot of 2 December 2026.
- The Colorado register shows a dormant entity renamed to the brand in December 2025; who filed that is not on the public record.

## Reproducing

While the hosts are live, every claim can be re-checked from the URLs, hashes and byte offsets given. [`tools/check-status.sh`](../tools/check-status.sh) re-queries DNS, HTTP status, the bundle hash and the public block lists; [`tools/verify-evidence.sh`](../tools/verify-evidence.sh) re-checks the evidence hashes.
