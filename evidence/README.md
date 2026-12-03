# Evidence

Captured on **2 December 2026** (UTC) as an anonymous visitor. `SHA256SUMS.txt` lists the hash of every file here; check them with `bash tools/verify-evidence.sh`.

| Folder | Contents |
|---|---|
| `api/` | Public API responses the home page requests anyway. `api.tpg199.com_Login_init.json` and `pgapi.vip_Login_init.json` are byte-identical. In `index_shouye.masked.json` the masked phone numbers and usernames are masked further (`******xxxxx`). |
| `http/` | `tpg199.com_index.defanged.html.txt` (the app shell; the hidden iframe on line 1 is defanged so the file cannot load the exploit host), response headers, the OSS bucket's referer-policy 403, CloudFront/S3 headers of the fake Play page. Also `sibling_index_check_20261203.tsv`: sizes and hashes of the sibling sites' index pages fetched on 3 December 2026 (the pages themselves are withheld). |
| `dns-whois/` | WHOIS and RDAP (registrant data is privacy-redacted by the registrars), DNS answers, the Colorado open-data record and transaction history for entity 20201977681. |
| `third-party/` | Third-party records: a table derived from urlscan.io's public search for `domain:sfefsege88.shop` (invite codes masked), the investigator's own two urlscan.io scans, and the Wayback Machine snapshots made on 3 December 2026. |
| `iframe/` | SHA-256 of the captured loader page, `cf-gate.js` and `cf-gate.css`. The samples themselves are **not** published. |

**Withheld on purpose** (hashes in [`WITHHELD_SHA256.txt`](WITHHELD_SHA256.txt)): the full app bundle, the original `index.html` with the live iframe, the iframe loader and decoded layers, the two employee-handbook PDFs, unredacted promo images and screenshots of any participant. They are kept with their hashes for law enforcement and the providers handling the reports.
