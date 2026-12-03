# Takedown log

[← back to README](../README.md) · [← infrastructure](infrastructure.md)

The first reports were filed on **2 December 2026**, follow-ups for domains found later on **3 December** (times in WIB, UTC+7) under the investigator's name, with an evidence PDF (10 pages in the first round, the 14-page public report in the follow-ups) and an IOC list attached where the channel allowed. Status is updated as replies arrive.

| Time (WIB) | Channel | What was reported | Result so far |
|---|---|---|---|
| 20:33 – 20:46 | **Cloudflare** abuse form, ×7 | `tpg199.com`, `tpg01.com`, `pgapi.vip`, `api.pgjob.net`, `pg-mr.com`, `thepalateglobal.com`, `8822102659.sfefsege88.shop` | 7 report IDs; automated reply "could not detect any abusive or malicious content" |
| 20:43 | **Netcraft** | 10 URLs | automated: 6 "no threats found", 4 "unavailable" |
| ~20:50 | **Google Safe Browsing**, social engineering ×6 | `tpg199.com`, `tpg01.com`, `pg-mr.com`, `www.pgapp.work`, `pgapi.vip`, `thepalateglobal.com` | "Submission was successful" ×6 |
| 20:55 | **Komdigi** (Ministry of Communication and Digital Affairs), `aduankonten@` | all domains, Indonesian-language report | delivered |
| 20:55 | **OJK Satgas PASTI** (illegal investment task force) | the scheme as illegal fund collection | delivered |
| 20:55 | **GMO Internet** (registrar) | `tpg199.com`, `tpg01.com` | delivered |
| 20:55 | **Gname** (registrar) | `pgapi.vip`, `pgjob.net`, `pg-mr.com`, `thepalateglobal.com`, `pgapp.work` | delivered |
| 20:55 | **Alibaba Cloud** | OSS bucket `pg1oss`, Alibaba Mail on `pg-mr.com`, `oursupingyou.cc` | delivered |
| 20:55 | **AWS Trust & Safety** | S3 + CloudFront `dd6anjpdhrldc` (`www.pgapp.work`) | **2 cases opened** (179621973900092, 179621975100997) |
| 20:55 | Cloudflare `abusereply@`, ×7 | per-report evidence and reproduction steps | delivered |
| 21:05 | Netcraft "report an issue" | dispute of the "no threats" result for 5 URLs, with screenshot | submitted for human review |
| ~21:15 | **Google Safe Browsing, Web Malware** ×4 | iframe loader page, iframe entry URL, `tpg199.com`, `tpg01.com` | "Submission was successful" ×4 |
| ~21:18 | **Netcraft**, malware | 5 URLs incl. loader page and `cf-gate.js` | automated: "no threats found" (`xGnIVHX77wbgYU7tlWnhq9E7vT0GI6xX`) |
| ~22:00 | Cloudflare `abusereply@` (report 7ff5c25bc02394b1) | malware + Cloudflare impersonation evidence for `sfefsege88.shop` | delivered |
| ~22:05 | **Gname**, follow-up | `pgapp01.vip` (promo video host, found after the first round) + exploit-framework escalation, public report attached | delivered |
| ~21:59 | **Cloudflare** abuse form | `www.pgapp01.vip` | report ID ef7e9987a94fdd74, confirmation received |
| 22:04 | Netcraft "report an issue" | dispute of the automated "no threats found" on the malware submission (5 URLs), with reproduction steps | submitted for human review |
| 3 Dec 00:44 | **Gname**, second follow-up | `sfefsege88.shop` (registrar identified later via GMO Registry RDAP: Gname, registered 2026-10-19) and `atrclll.net` | delivered |
| 3 Dec 00:44 | **GMO**, follow-up | `palateglobal88.com`, `pg-appa.com` | delivered |
| 3 Dec 00:44 | **Name SRS AB** (registrar) | `pg-palate.com` | delivered |
| 3 Dec 00:44 | **Cosmotown** (registrar) | `pg-palateglobal.com` | delivered |
| 3 Dec 00:44 | **Telegram** (`abuse@`) | `t.me/THE_PALATE_GLOBAL` | delivered |
| 3 Dec 01:22 – 01:29 | **Cloudflare** abuse form, ×5 | `www.pg-palate.com`, `palateglobal88.com` (the two handbook PDFs), `pg-appa.com`, `pg-palateglobal.com`, `atrclll.net` | report IDs c5c2587a43828b76, 2b848e715fc7e3d4, 0854fec5d77fa728, 2454988c398610d4, 9b6cbfa93a12fbfb; confirmations received; automated reply "could not detect any abusive or malicious content" for four of them (3 Dec 02:50 – 04:22), none yet for `pg-appa.com` |
| 3 Dec 01:22 | **Internet Archive** (`info@`) | the two captures from the iframe host that the archive stored as a side effect of this investigation's Save Page Now request ([infrastructure](infrastructure.md#wayback-machine-snapshots)); asked to restrict their playback and keep the `tpg199.com` captures | delivered |
| 3 Dec 07:01 – 07:04 | **Alibaba Cloud**, automated notice ×3 | reply to the report of 2 December | "Alibaba Cloud did not provide services to the asset you complained about", listing `pg-mr.com` and `tpg199.com`; the OSS bucket and the mailboxes named in the report were not assessed. Re-reported at 10:43 (below) |
| 3 Dec 09:11 – 09:13 | **Gname**, automated reply ×3 | reply to all three e-mails | "we do not accept or monitor abuse reports via email": reports must go through Gname's web form. Resubmitted through the form at 11:02 – 11:11 (below) |
| 3 Dec 10:43 | Cloudflare `abusereply@`, ×4 | further evidence for reports 2454988c398610d4, 9b6cbfa93a12fbfb, 2b848e715fc7e3d4 and c5c2587a43828b76: the first-hand check of the sibling pages and what the handbook files contain | delivered; tickets #24045942 – #24045945 |
| 3 Dec 10:43 | **Alibaba Cloud**, re-report | only the OSS bucket `pg1oss` and the Alibaba Mail service of `pg-mr.com`, with a way to verify each | delivered |
| 3 Dec 11:02 – 11:11 | **Gname**, web form ×3 (category "Illegal Activities") | `sfefsege88.shop`; the six PG names `pgapi.vip`, `pgjob.net`, `pg-mr.com`, `thepalateglobal.com`, `pgapp.work`, `pgapp01.vip`; and `atrclll.net`, each with screenshots | accepted; cases GW2026120312022891, GW2026120312094478, GW2026120312111355 |
| pending | Telegram and WhatsApp in-app reports | channels found after the first round | not yet filed |

Observed on 3 December: `tpg120.com`, a sibling site found later and not in these reports, already had registry status clientHold (last registry update 1 December 05:31 UTC, before the first report). The reason is not public; it is noted here so that it is not mistaken for a result of these reports.

All 15 report e-mails of 2 December and the 11 e-mails of 3 December (5 follow-ups, the note to the Internet Archive, and 5 messages with further evidence) were confirmed delivered by the sending service; no bounces. Status checks on 2 December 21:33 WIB and 3 December 10:31 WIB: none of the domains was yet listed by Komdigi TrustPositif or flagged by Google Safe Browsing, and on 3 December `tpg199.com`, `tpg01.com`, `pg-palateglobal.com` and `pg-appa.com` still answered, `tpg199.com` with the hidden iframe in place. Re-check any time with [`tools/check-status.sh`](../tools/check-status.sh).

## Why the scanners said "no threats found"

Netcraft and Cloudflare's first replies were automated and negative. That was expected, and partly avoidable:

1. **Wrong detector.** URL scanners are built for credential phishing (a copy of a real bank's login page) and malware downloads. PG uses its own invented brand and asks for money, not passwords, so nothing matches.
2. **Nothing to see in the HTML.** The page is an empty app shell; the incriminating text is inside a JavaScript bundle, and the payment screens only appear after registration. Crawlers do not register.
3. **Unhelpful URLs (my mistake).** Four of the submitted URLs answer a plain `GET` with nothing useful: `pgapi.vip/index.php/api/` and `thepalateglobal.com` return 404, `wss://api.pgjob.net/ws/v2` is a WebSocket, and the OSS bucket refuses requests without a `Referer`. To a scanner they look dead.
4. **Cloaking.** The iframe host returns an empty body to plain requests and serves its loader only to a browser-like request chain.
5. **Wrong door.** Two reports missed their target. Gname's WHOIS abuse address answers automatically that it takes reports only through its web form. The three Gname reports were filed again through that form on 3 December and received case numbers. Alibaba Cloud's notices assessed the two website names mentioned in the e-mail, which sit behind Cloudflare, not the bucket and mailboxes the report named.

What worked better: reporting the hidden iframe as **malware**, giving scanners URLs that return content, writing reproduction steps a human can follow in two minutes, and going to the parties who can act without a classifier: **registrars**, **hosting providers**, and Indonesia's **Komdigi** and **OJK**.

Next: [methodology →](methodology.md)
