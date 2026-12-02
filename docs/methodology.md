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
| Integrity | SHA-256 of every captured file, UTC capture times | [`evidence/SHA256SUMS.txt`](../evidence/SHA256SUMS.txt) |

## What was not done

- No account was registered and no login, top-up or form submission was made on the scam's services.
- No port scanning, directory brute-forcing, vulnerability testing or load of any kind.
- The iframe loader was not executed, and its exploit stages were not requested.
- No attempt was made to identify individuals behind the operation.

## Redaction policy

| Material | Treatment |
|---|---|
| Any participant or victim | not included; this case began with a family member, who is not identified |
| Masked phone numbers / usernames in API data | masked further (`******xxxxx`) in published copies |
| Names of individuals in the scam's documents (a "CEO", an Indonesian "person in charge", a decree founder) | redacted; they may be nominees or people whose names were borrowed |
| Group photo of people in "About PG" | pixelated |
| QR codes in promo images | pixelated |
| Real brands (Cloudflare, Google Play, TripAdvisor, food platforms) | shown as impersonated, never as participants |
| Full app bundle, full iframe loader, unredacted originals | withheld; hashes published; originals kept for the authorities |

## Limits

- The web/API origin behind Cloudflare is unknown.
- `sfefsege88.shop` registration data could not be read (registry rate limit at the time).
- The Coruna link is a **match to published descriptions**, not a sample-to-sample comparison and not proof of any infection.
- Promises, prices and events change daily; the captures are a snapshot of 2 December 2026.
- The Colorado entity exists on the public register; whether it is controlled by the operators is not known.

## Reproducing

While the hosts are live, every claim can be re-checked from the URLs, hashes and byte offsets given. [`tools/check-status.sh`](../tools/check-status.sh) re-queries DNS, HTTP status, the bundle hash and the public block lists; [`tools/verify-evidence.sh`](../tools/verify-evidence.sh) re-checks the evidence hashes.
