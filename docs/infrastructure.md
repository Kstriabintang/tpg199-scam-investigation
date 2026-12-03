# Infrastructure

[← back to README](../README.md) · [← technical analysis](technical-analysis.md)

## Domains

| Domain / host | Role | Created (UTC) | Registrar | Resolves to |
|---|---|---|---|---|
| `tpg199.com`, `api.tpg199.com` | victim web app + API | 2026-03-13 08:18:11 | GMO Internet Group (Onamae.com) | Cloudflare |
| `tpg01.com`, `api.tpg01.com` | byte-identical mirror; serves `111.png` background | 2026-03-13 08:18:15 | GMO Internet Group (Onamae.com) | Cloudflare |
| `pgapi.vip` | API hard-coded in the packaged app | 2026-03-13 08:02:29 | Gname.com | Cloudflare |
| `pgjob.net`, `api.pgjob.net` | chat WebSocket `wss://api.pgjob.net/ws/v2` | 2017-01-20 12:56:52 (aged domain) | Gname.com | Cloudflare |
| `pg-mr.com` | "The Palate Global" landing page; mail domain | 2008-10-29 03:17:13 (aged domain) | Gname.com | Cloudflare; MX Alibaba Mail SG |
| `thepalateglobal.com` | `web_url` ("official website") in the app config | 2026-01-04 06:13:08 | Gname.com | Cloudflare → nginx 404 |
| `www.pgapp01.vip` | promo video `pg-in.mp4` (52 MB, `video_url` in `index/shouye`); a urlscan.io screenshot of `pgapp01.vip/<invite code>` shows the PG register page | 2026-04-03 14:45:51 | Gname.com | Cloudflare |
| `8822102659.sfefsege88.shop` | hidden iframe; Coruna-like loader; fake Cloudflare gate | 2026-10-19 13:38:24 | Gname.com (GMO Registry RDAP) | Cloudflare (172.67.185.75, 104.21.19.62) |
| `palateglobal88.com` | serves the two "employee handbook" PDFs | 2026-03-13 08:18:13 | GMO Internet Group (Onamae.com) | Cloudflare |
| `www.pg-palate.com` | "PG Employee Handbook" page; links to the PDFs, `t.me/THE_PALATE_GLOBAL` and a WhatsApp channel; target of the QR code in the "Regarding PG" poster | 2026-04-14 10:27:14 | Name SRS AB | Cloudflare |
| `tpg120.com` | sibling PG site; a urlscan.io screenshot (21 Nov) shows the same "Daftar akun PG" register page | 2026-03-13 08:18:09 | GMO Internet Group (Onamae.com) | registry status **clientHold** (last update 2026-12-01 05:31:30 UTC; reason not public); no DNS answer on 2 Dec 17:14 UTC |
| `pg-palateglobal.com` | sibling PG site; a urlscan.io screenshot (21 Nov) shows the PG home page | 2026-09-23 05:32:19 | Cosmotown (TuringSign Inc.) | Cloudflare |
| `pg-appa.com` | sibling PG site on invite-code paths; a urlscan.io screenshot (27 Nov) shows the PG register page | 2026-11-22 11:13:21 | GMO Internet Group (Onamae.com) | Cloudflare |
| `atrclll.net` | differently branded ("ATR") English register page asking for a payment password, a Telegram handle and an invitation code; urlscan.io screenshot (30 Nov) | 2026-10-23 06:31:44 | Gname.com | Cloudflare |
| `www.pgapp.work` | fake Google Play page | 2026-05-30 07:25:01 | Gname.com | Amazon CloudFront `dd6anjpdhrldc.cloudfront.net` → S3 |
| `oursupingyou.cc` | support chat (`channelId=f8d0bb7c-…`) | 2026-05-09 10:15:23 | Dominet (HK) | registry status **clientHold** (already suspended) |
| `pg1oss.oss-ap-southeast-1.aliyuncs.com` | images, avatars, promo posters | — | — | Alibaba Cloud OSS, Singapore |
| `video.gtmarketing01.com` | older promo images (2025) | — | — | — |

**Registration pattern.** `pgapi.vip` at 08:02:29 (Gname), then `tpg120.com` at 08:18:09, `tpg199.com` at 08:18:11, `palateglobal88.com` at 08:18:13 and `tpg01.com` at 08:18:15 (all GMO) on 13 March 2026: the API first, then four front-end names within six seconds. New PG names kept coming: `pg-palateglobal.com` (23 September, Cosmotown) and `pg-appa.com` (22 November, GMO). `atrclll.net` (23 October, Gname), a differently branded page, shares the nameserver pair. The iframe host `sfefsege88.shop` is newer (19 October 2026); the loader's "2026-10-05" comment predates it, so the tooling is older than this host. The aged `.com`/`.net` domains (2008, 2017) were most likely bought or re-registered for credibility; WHOIS does not show when they changed hands.

**One Cloudflare account.** `tpg199.com`, `tpg01.com`, `pgapi.vip`, `pgjob.net`, `pg-mr.com`, `thepalateglobal.com`, `pgapp01.vip`, `sfefsege88.shop`, `palateglobal88.com`, `pg-palate.com`, `pg-palateglobal.com`, `pg-appa.com`, `atrclll.net` and `tpg120.com` (per WHOIS; it no longer resolves) all use the nameserver pair `demi.ns.cloudflare.com` / `woz.ns.cloudflare.com`. Cloudflare assigns nameserver pairs per account, so a shared pair across fourteen unrelated-looking domains is a strong (not conclusive) sign of a single account.

`pgapp.work` is the exception: its apex uses a different Cloudflare pair (`ace` / `mckinley`) and its `www` host points to AWS CloudFront, so the fake Play page may be run from a separate account or by a supplier.

All registrant data is privacy-redacted by the registrars. Raw WHOIS, RDAP and DNS: [`evidence/dns-whois/`](../evidence/dns-whois/).

## Independent records

### urlscan.io scans by others

Other people had scanned sibling sites before this investigation. urlscan.io's public search for `domain:sfefsege88.shop` returned seven public scans when read on 2 December at 17:14 UTC, submitted by others between 21 and 30 November 2026. urlscan's search matches any domain a scanned page contacted, so **urlscan indexes these scans under `sfefsege88.shop`**; the request lists themselves need a urlscan login and were not read. Each public result page carries urlscan's automated label "Potentially Malicious". Submission method and country are urlscan metadata; who the submitters are is not known.

| Scanned (UTC) | Page (invite codes masked) | Submitted | Screenshot shows | urlscan result |
|---|---|---|---|---|
| 2026-11-21 09:26 | `pg-palateglobal.com/` | manual, from ID | PG home page with a "Tips" pop-up | [01a1fd6d…](https://urlscan.io/result/01a1fd6d-417e-7364-a07d-69eb7d6f7e4e/) |
| 2026-11-21 13:52 | `tpg120.com/#/pages/register/index` | API, tag `@phish_report`, from FI | "Daftar akun PG" register page | [01a1fe61…](https://urlscan.io/result/01a1fe61-07e4-770b-9326-76dfc6d42f3a/) |
| 2026-11-27 04:15 | `pg-appa.com/<code>` | manual, from ID | the same register page | [01a21b37…](https://urlscan.io/result/01a21b37-3dd5-7681-9654-b6000fa90429/) |
| 2026-11-29 03:44 | `pg-appa.com/` | manual, from ID | not reviewed | [01a22567…](https://urlscan.io/result/01a22567-9718-754a-a734-559c1bb049b1/) |
| 2026-11-29 03:47 | `pg-appa.com/<code>` | manual, from ID | not reviewed | [01a22569…](https://urlscan.io/result/01a22569-b198-73fe-88a6-9246e9663c59/) |
| 2026-11-30 12:50 | `pgapp01.vip/<code>` | manual, from ID | the same register page | [01a22c81…](https://urlscan.io/result/01a22c81-eb8b-733e-9ee6-baca2db4a9a5/) |
| 2026-11-30 16:25 | `atrclll.net/<code>` | API, from KR | English "to register" form titled "ATR" | [01a22d45…](https://urlscan.io/result/01a22d45-bc0a-7461-8cbe-0683d85c44a9/) |

`tpg120.com` was registered two seconds before `tpg199.com`, and its scanned URL uses a route that also appears in the `tpg199.com` bundle (`pages/register/index`). When checked on 2 December at 17:14 UTC (3 December WIB) its registry status was `clientHold` (registry last updated 2026-12-01 05:31:30 UTC) and it gave no DNS answer. The reason for a hold is not public: registrars also use it for payment or verification problems, not only for abuse. `tpg120.com` was not among the domains reported in this investigation.

`atrclll.net` is a differently branded register page that loaded the same hidden-iframe host (per urlscan's index) and uses the same Cloudflare nameserver pair. A plain fetch on 3 December confirmed the iframe (below). Whether it belongs to the same operation is not established here.

**Checked first-hand on 3 December 2026 (03:32 UTC).** A plain fetch of each page's HTML, with nothing executed, showed that `pg-palateglobal.com` and `pg-appa.com` return the same 6,343-byte `index.html` as `tpg199.com`, byte for byte (SHA-256 `f937558a…ef227f`, the hash listed for the 2 December capture), and serve the same app bundle (SHA-256 `c98671cb…a230b`). They are the same application under other names, hidden iframe included. `atrclll.net/` is a wrapper that frames `atrclll.net/h5/index.html`, a 3,420-byte page titled "ATR" that contains the same `__c2frame` iframe tag, with the same host and the same numeric id, as `tpg199.com`. Hashes: [`evidence/http/sibling_index_check_20261203.tsv`](../evidence/http/sibling_index_check_20261203.tsv).

The investigator then submitted `tpg199.com` and `tpg01.com` to urlscan.io on 2 December 2026 (17:50 and 17:55 UTC), the first public scans of either name there. Both carry the same automated label and **both are indexed under `sfefsege88.shop`** as well: [01a237e1…](https://urlscan.io/result/01a237e1-10a3-70f8-a1af-27dc0e2d7de0/) (`tpg199.com`) and [01a237e5…](https://urlscan.io/result/01a237e5-bb32-70fa-abdd-48098fc52025/) (`tpg01.com`). Table: [`evidence/third-party/urlscan_scans_investigator.tsv`](../evidence/third-party/urlscan_scans_investigator.tsv).

Derived table with full scan IDs: [`evidence/third-party/urlscan_scans_sfefsege88.tsv`](../evidence/third-party/urlscan_scans_sfefsege88.tsv); WHOIS and DNS for the four names in [`evidence/dns-whois/`](../evidence/dns-whois/).

### Wayback Machine snapshots

Before this, the Wayback Machine held no capture of `tpg199.com`, `tpg01.com`, the app bundle, `pg-palate.com`, the handbook PDFs or the fake Play page, and urlscan.io had no scan of `tpg199.com` or `tpg01.com`: every capture of the main site was this investigation's own. On 2 December 2026 between 17:16 and 17:25 UTC (3 December, 00:16–00:25 WIB) the scheme's public URLs were submitted to the Wayback Machine's "Save Page Now", so that an independent archive holds them if the sites disappear.

| URL | Snapshot (UTC) |
|---|---|
| `tpg199.com/` | 2026-12-02 17:16:45 |
| `tpg199.com/static/js/index.82aae029.js` (app bundle) | 2026-12-02 17:17:53 |
| `tpg01.com/` | 2026-12-02 17:18:33 |
| `pg-mr.com/` | 2026-12-02 17:19:20 |
| `www.pg-palate.com/` | 2026-12-02 17:20:04 |
| `palateglobal88.com/Buku_Pegangan_Karyawan_PG.pdf` | 2026-12-02 17:20:46 |
| `palateglobal88.com/PG_Employee_Handbook.pdf` | 2026-12-02 17:21:23 |
| `www.pgapp.work/2723387297/…_content_t2.html` (fake Play page) | 2026-12-02 17:22:04 |
| `pg-palateglobal.com/` | 2026-12-02 17:23:20 |
| `atrclll.net/` | 2026-12-02 17:24:16 |
| `pg-appa.com/` | not saved (the archive answered HTTP 520 twice); urlscan.io holds three scans by others |

The archive already held captures by others of `pg-palateglobal.com`, `atrclll.net` and `pg-appa.com`, each made on the day the domain was registered (23 September, 23 October and 22 November 2026).

The snapshots are listed as timestamps, not links; open one at `https://web.archive.org/web/<timestamp>/<url>`. Full list: [`evidence/third-party/wayback_snapshots.tsv`](../evidence/third-party/wayback_snapshots.tsv).

> [!CAUTION]
> Saving `tpg199.com` made the archive's own browser load the page, hidden iframe included, and the archive **stored the iframe's loader page** as well (capture 17:16:46 UTC; 60,279 bytes, against 59,912 bytes in this investigation's capture, with the same markers). The snapshots of `tpg199.com`, `tpg01.com`, `pg-palateglobal.com` and `atrclll.net` may therefore load it. **Do not open them on an iPhone.** That is why they are not linked here; the handbook PDFs and the bundle are not linked because this repository withholds them.

The Internet Archive was notified on 3 December 2026 and asked to restrict playback of the captures from the iframe host ([takedown log](takedown-log.md)).

## Hosting

| Layer | Provider | How it was identified |
|---|---|---|
| Web app, API, landing, iframe host | **Cloudflare** proxy; origin hidden | `server: cloudflare`, Cloudflare IPs only; no unproxied subdomain found; origin headers stripped |
| Origin web server for `thepalateglobal.com` | nginx (version hidden) | its 404 page |
| Images and promo posters | **Alibaba Cloud OSS, Singapore**, bucket `pg1oss` | `Server: AliyunOSS`, `x-oss-*` headers; bucket has a **referer policy** (403 `You are denied by bucket referer policy` without `Referer: https://tpg199.com/`) |
| Recruitment mail `@pg-mr.com` | **Alibaba Mail, Singapore** | MX `mx1/mx2.sg.aliyun.com`, SPF `include:spf.sg.aliyun.com`, `mail.pg-mr.com` → `mail.sg.aliyun.com` → `alimail-access-agent-ay29sg.aliyuncs.com` (47.246.110.147, 47.246.165.52, AS45102) |
| Fake Google Play page | **Amazon S3 + CloudFront** | `Server: AmazonS3`, `x-amz-cf-pop: SIN3-P3`, `via: … cloudfront.net`, distribution `dd6anjpdhrldc` (52.85.31.109, AS16509) |
| Analytics | DCloud uni-stat | beacon to `tongji-collector.dcloud.net.cn`, AppID `__UNI__FFB4B97` |
| Support chat | `oursupingyou.cc` | from `telegram_url` in the config |

### Reachability from other countries

`check-host.net` HTTP checks on 2 December 2026, ~14:00 UTC:

| URL | Result |
|---|---|
| `https://tpg199.com/` | 200 from Brazil, Switzerland, Germany, India, Iran, Iceland, Italy, Netherlands, Poland, Serbia, Russia |
| `https://pg-mr.com/` | 200 from 10 of 12 nodes (Frankfurt 522, Dallas timeout) |
| `https://thepalateglobal.com/` | 404 everywhere (nginx) |
| `https://pgapi.vip/index.php/api/` | 404 to `GET` everywhere (the API answers `POST` on specific actions) |

No geo-blocking of the main site was observed. The 404s explain why some URL scanners reported these hosts as "unavailable" (see [takedown log](takedown-log.md)).

### Passive DNS history

From Mnemonic passive DNS, queried 2 December 2026 (free tier, partly rate-limited). These addresses are **historical**; they predate the current campaign and are not claimed to be the current origin.

| Host | Address | Seen | Network |
|---|---|---|---|
| `pgjob.net` | 115.29.184.139 | 2017 | Alibaba Cloud (CN) |
| `pgjob.net` | 47.104.104.148 | 2018-01 → 2021-10 | Alibaba Cloud (Qingdao) |
| `pgjob.net` | 47.104.87.76 | 2021-12 → 2022-02 | Alibaba Cloud (Qingdao) |
| `pgjob.net` | 82.156.191.116 | 2022-02-15 | Tencent Cloud |
| `pgjob.net` | Cloudflare | from 2022-05-09 | — |
| `pg-mr.com` | 154.91.166.180 | 2021-01 | — |

## Origin

The web and API origin is not exposed. Finding it would take active techniques (scanning address space for the site's certificate or content), which were out of scope. Cloudflare forwards abuse reports to the origin host; registrars can suspend the domains outright.

Next: [takedown log →](takedown-log.md)
