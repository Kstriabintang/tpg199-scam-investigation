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
| `www.pgapp01.vip` | promo video `pg-in.mp4` (52 MB, `video_url` in `index/shouye`) | 2026-04-03 14:45:51 | Gname.com | Cloudflare |
| `8822102659.sfefsege88.shop` | hidden iframe; Coruna-like loader; fake Cloudflare gate | 2026-10-19 13:38:24 | Gname.com (GMO Registry RDAP) | Cloudflare (172.67.185.75, 104.21.19.62) |
| `palateglobal88.com` | serves the two "employee handbook" PDFs | 2026-03-13 08:18:13 | GMO Internet Group (Onamae.com) | Cloudflare |
| `www.pg-palate.com` | "PG Employee Handbook" page; links to the PDFs, `t.me/THE_PALATE_GLOBAL` and a WhatsApp channel; target of the QR code in the "Regarding PG" poster | 2026-04-14 10:27:14 | Name SRS AB | Cloudflare |
| `www.pgapp.work` | fake Google Play page | 2026-05-30 07:25:01 | Gname.com | Amazon CloudFront `dd6anjpdhrldc.cloudfront.net` → S3 |
| `oursupingyou.cc` | support chat (`channelId=f8d0bb7c-…`) | 2026-05-09 10:15:23 | Dominet (HK) | registry status **clientHold** (already suspended) |
| `pg1oss.oss-ap-southeast-1.aliyuncs.com` | images, avatars, promo posters | — | — | Alibaba Cloud OSS, Singapore |
| `video.gtmarketing01.com` | older promo images (2025) | — | — | — |

**Registration pattern.** `pgapi.vip` at 08:02:29 (Gname), then `tpg199.com` at 08:18:11, `palateglobal88.com` at 08:18:13 and `tpg01.com` at 08:18:15 (all GMO) on 13 March 2026: the API first, then three front-end names within four seconds. The iframe host `sfefsege88.shop` is newer (19 October 2026); the loader's "2026-10-05" comment predates it, so the tooling is older than this host. The aged `.com`/`.net` domains (2008, 2017) were most likely bought or re-registered for credibility; WHOIS does not show when they changed hands.

**One Cloudflare account.** `tpg199.com`, `tpg01.com`, `pgapi.vip`, `pgjob.net`, `pg-mr.com`, `thepalateglobal.com`, `pgapp01.vip`, `sfefsege88.shop`, `palateglobal88.com` and `pg-palate.com` all use the nameserver pair `demi.ns.cloudflare.com` / `woz.ns.cloudflare.com`. Cloudflare assigns nameserver pairs per account, so a shared pair across ten unrelated-looking domains is a strong (not conclusive) sign of a single account.

`pgapp.work` is the exception: its apex uses a different Cloudflare pair (`ace` / `mckinley`) and its `www` host points to AWS CloudFront, so the fake Play page may be run from a separate account or by a supplier.

All registrant data is privacy-redacted by the registrars. Raw WHOIS, RDAP and DNS: [`evidence/dns-whois/`](../evidence/dns-whois/).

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
