# Evidence

Captured on **2 December 2026** (UTC) as an anonymous visitor. `SHA256SUMS.txt` lists the hash of every file here; check them with `bash tools/verify-evidence.sh`.

| Folder | Contents |
|---|---|
| `api/` | Public API responses the home page requests anyway. `api.tpg199.com_Login_init.json` and `pgapi.vip_Login_init.json` are byte-identical. In `index_shouye.masked.json` the masked phone numbers and usernames are masked further (`******xxxxx`). |
| `http/` | `tpg199.com_index.html` (the app shell with the hidden iframe on line 1), response headers, the OSS bucket's referer-policy 403, CloudFront/S3 headers of the fake Play page. |
| `dns-whois/` | WHOIS and RDAP (registrant data is privacy-redacted by the registrars), DNS answers, the Colorado open-data record for entity 20201977681. |
| `iframe/` | SHA-256 of the captured loader page, `cf-gate.js` and `cf-gate.css`. The samples themselves are **not** published. |

**Withheld on purpose:** the full app bundle (`index.82aae029.js`, SHA-256 `c98671cb82ad9f9fab1631a25e9145e36823bfcc8d3e0cb75891811d665a230b`), the iframe loader and decoded layers, unredacted promo images and screenshots of any participant. They are kept with their hashes for law enforcement and the providers handling the reports.
