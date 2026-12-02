<div align="center">

# PG / The Palate Global

### Anatomy of a "pay-to-get-hired" scam aimed at Indonesia, and the Coruna-like iPhone exploit framework it loads in a hidden iframe

<p>
<a href="report/PG-tpg199-investigation-report.pdf"><img alt="Report" src="https://img.shields.io/badge/report-PDF-F04438?style=for-the-badge&labelColor=0B1220"></a>
<a href="iocs/iocs.csv"><img alt="IOCs" src="https://img.shields.io/badge/IOCs-CSV%20%C2%B7%20JSON-F5A524?style=for-the-badge&labelColor=0B1220"></a>
<a href="docs/untuk-korban.md"><img alt="Untuk korban" src="https://img.shields.io/badge/untuk%20korban-Bahasa%20Indonesia-1f8b4c?style=for-the-badge&labelColor=0B1220"></a>
</p>

<p>
<img alt="Scheme" src="https://img.shields.io/badge/scheme-job%20deposit%20%C2%B7%20Ponzi%20%C2%B7%20pyramid-F04438?style=flat-square&labelColor=13213A">
<img alt="Target" src="https://img.shields.io/badge/target-Indonesia%20(%2B62%2C%20Rp%2C%20WIB)-F04438?style=flat-square&labelColor=13213A">
<img alt="Finding" src="https://img.shields.io/badge/finding-Coruna--like%20iOS%20exploit%20framework-F04438?style=flat-square&labelColor=13213A">
<img alt="Method" src="https://img.shields.io/badge/method-passive%20OSINT%20%C2%B7%20no%20account-F5A524?style=flat-square&labelColor=13213A">
<img alt="Status" src="https://img.shields.io/badge/status-live%20on%202026--12--02%20%C2%B7%20takedown%20requested-F5A524?style=flat-square&labelColor=13213A">
</p>

**An investigation by Ksatria Bintang Samudra** · captured 2 December 2026

<img src="docs/img/screens/01-home.jpg" alt="tpg199.com home: 'As a partner of the Indonesian government'" width="230">
<img src="docs/img/screens/02-register.jpg" alt="Register page with invite code and borrowed brand logos" width="230">
<img src="docs/img/screens/06-fake-google-play.jpg" alt="Fake Google Play install page" width="230">

</div>

---

## TL;DR

- **What it is.** `tpg199.com` runs a mobile web app called **PG** that "hires" Indonesians as permanent employees. To get a position you top up a balance and pay a **"Jaminan Kerja" (Job Guarantee)**, from tens of thousands to millions of rupiah. Daily "tasks" (rating restaurant photos, from Rp 2.100 per task at the entry level) are the cover; the real money is **recruiting**: referral rewards and a three-level downline commission (Team A 10 %, B 5 %, C 2 %). The published rules have the structure of a **pyramid scheme**, and with no visible revenue other than deposits, payouts can only come from deposits (**Ponzi**). Its own employee handbook promises a JR3 member **Rp 135.000 a day, Rp 49.275.000 a year, for a Rp 4.560.000 deposit**.
- **The app gives itself away.** Its own code holds the pay-to-join message, a leftover "your withdrawal is waiting for the tax office, 72 hours" notice from **COSCOIN**, a crypto platform against which Washington State's securities regulator issued a Statement of Charges alleging securities fraud in January 2024 (the document quotes the same notice almost word for word), a "Pajak" (tax) line on withdrawals, Indian IFSC + USDT-TRC20 payout fields, and a Thai baht exchange rate in the API. One kit, reused across countries.
- **Its social proof is generated.** The public API returns **205 "referral reward" announcements in a fixed order**: the first 119 cycle through the same six grades (FE1 → JR2 → FE3 → JR3 → FE2 → JR1) without a single break, the next 80 repeat it without JR1, and none has a date or time. FE1, FE2 and FE3 appear exactly 36 times each, although FE3 needs a Rp 81.880.000 deposit.
- **It also targets the visitor's phone.** Every page load embeds a **hidden 0×0 iframe** to `sfefsege88.shop`. That iframe serves an obfuscated framework that **matches Google GTIG's published description of the "Coruna" iOS exploit kit** (used, per GTIG, by UNC6691, a financially motivated actor operating from China, to steal financial information), wrapped in a telemetry layer whose Chinese comments talk about a **"chain decryptor"**. It also ships a **fake Cloudflare "Verify you are human" page**.
- **Infrastructure.** 14 domains sit on the same Cloudflare nameserver pair (`demi`/`woz`), a strong sign of a single account; images sit in an **Alibaba Cloud OSS** bucket in Singapore, recruitment mail on **Alibaba Mail**, and a **fake Google Play page** on **Amazon S3 + CloudFront**. `tpg120.com` (a sibling PG site), `tpg199.com`, `palateglobal88.com` (which hosts the "employee handbook") and the mirror `tpg01.com` were registered **within 6 seconds**. Other people's public urlscan.io scans (21–30 November) recorded more sibling sites, which urlscan indexes under the iframe host.
- **Status.** Reported on 2 December 2026 to Indonesia's Komdigi and OJK, the registrars (GMO Internet, Gname), Cloudflare, AWS, Alibaba Cloud, Google Safe Browsing and Netcraft. See the [takedown log](docs/takedown-log.md). Its public pages were saved to the Wayback Machine the same night ([snapshots](docs/infrastructure.md#wayback-machine-snapshots)).

> [!WARNING]
> **If you or a relative uses PG on an iPhone:** iOS **17.2.1 and older** is the published target range of the Coruna kit. **Update to the newest iOS your iPhone offers, whatever version you have now**; if you cannot, turn on **Lockdown Mode** (Google reports that the kit stops when it detects it). Then change your banking and e-wallet passwords. Which exploits this particular build serves is unknown, so no iOS version is presented here as safe. Panduan Bahasa Indonesia: [docs/untuk-korban.md](docs/untuk-korban.md).

---

## Key findings

| # | Finding | Evidence |
|---|---|---|
| 1 | Paying a "Job Guarantee" is the entry ticket, and the balance must be topped up first | [code card](docs/img/inspect/01-job-guarantee.png) · [promo article](docs/img/promo-public/job-guarantee-why.jpg) |
| 2 | The code still holds another platform's "tax" withdrawal stall (COSCOIN), and the withdrawal form has a "Pajak" (tax) line | [code card](docs/img/inspect/02-withdrawal.png) |
| 3 | Rewards are for recruiting: per-recruit cash + Team A/B/C 10 %/5 %/2 % on downline upgrades | [promo 2026-12-02](docs/img/promo-public/special-benefits-2026-12-02.jpg) |
| 4 | 205 "referral reward" notices in a fixed grade rotation, with equal counts and no timestamps: generated social proof | [API card](docs/img/inspect/05-social-proof.png) |
| 5 | Hidden 0×0 iframe on every page → Coruna-like iOS exploit framework + fake Cloudflare challenge | [view-source](docs/img/screens/07-view-source-hidden-iframe.png) · [loader card](docs/img/inspect/07-loader.png) · [trait table](docs/img/inspect/08-coruna-traits.png) |
| 6 | Borrowed legitimacy: "partner of the Indonesian government", a fake Google Play page, a wall of real food-platform logos, a dormant Colorado company renamed to the brand in December 2025, and a real Indonesian micro company registered for consulting and advertising, not finance | [screens](#the-app-as-a-visitor-sees-it) · [legitimacy](docs/scheme.md#how-it-looks-legitimate) |
| 7 | One operator: 13 PG names on one Cloudflare nameserver pair (a differently branded page, `atrclll.net`, shares it), `api.tpg199.com` = `pgapi.vip` (byte-identical API), same app shell on `tpg01.com` | [infrastructure](docs/infrastructure.md) |
| 8 | Older than the domain: backend content dates back to **January 2025**; the current domains were registered in **March 2026** | [timeline](#timeline) |
| 9 | The scheme's own handbook promises a JR3 member Rp 135.000 a day and Rp 49.275.000 a year on a Rp 4.560.000 deposit (on its own figures, 10.8 times the deposit a year) | [handbook table](docs/img/promo-public/handbook-p11-guarantee-table.jpg) · [grades](docs/scheme.md#grades-and-rewards) |
| 10 | Others recorded it first: seven public urlscan.io scans by other submitters (21–30 Nov 2026) of six PG pages and one differently branded page (`atrclll.net`), all indexed by urlscan under the iframe host `sfefsege88.shop`; one sibling, `tpg120.com`, was registered 2 seconds before `tpg199.com` | [independent records](docs/infrastructure.md#independent-records) |

---

## How the scheme works

```mermaid
flowchart TB
    A["Invite link from a friend,<br/>relative or group chat"] --> B["Register on tpg199.com<br/>(+62 phone, PIN, invite code)"]
    B --> C["'Isi Saldo'<br/>top up the balance<br/>(bank, QR, USDT-TRC20)"]
    C --> D["Pay 'Jaminan Kerja'<br/>for a grade<br/>JR · SR · CR · FE levels"]
    D --> E["Daily 'tasks'<br/>rate restaurant photos<br/>from Rp 2.100 per task"]
    D --> F["Recruit others<br/>referral reward per recruit<br/>+ Team A 10% · B 5% · C 2%"]
    F -->|"deposits: the only<br/>visible source of payouts"| E
    E --> G["Request withdrawal"]
    G --> H{"Typical of this kind of scheme:<br/>small early withdrawals<br/>go through"}
    H -->|"upgrade, 'tax',<br/>fee, 72-hour review"| I["Typical outcome:<br/>funds frozen,<br/>deposit lost"]
    style D fill:#F04438,color:#fff,stroke:#F04438
    style F fill:#F5A524,color:#0B1220,stroke:#F5A524
    style I fill:#0B1220,color:#fff,stroke:#F04438
```

The app promises the deposit is "always the personal property of the employee", refundable "at any time" and automatically after one year ([promo article](docs/img/promo-public/job-guarantee-promise-and-upgrade.jpg)). The same article says moving up a grade means **paying the higher guarantee in full first**, and the code already carries a withdrawal-delay notice left over from a deployment branded COSCOIN. Details, grades and the promo calendar: **[docs/scheme.md](docs/scheme.md)**.

---

## Evidence

### The app as a visitor sees it

Anonymous visitor, Android Chrome user agent, 390 × 844, no account, 2 December 2026.

| Home | Register | "About PG" (redacted) | Landing page | Fake Google Play |
|---|---|---|---|---|
| <img src="docs/img/screens/01-home.jpg" width="160"> | <img src="docs/img/screens/02-register.jpg" width="160"> | <img src="docs/img/screens/04-about-pg-redacted.jpg" width="160"> | <img src="docs/img/screens/05-pg-mr-landing.jpg" width="160"> | <img src="docs/img/screens/06-fake-google-play.jpg" width="160"> |
| "As a partner of the Indonesian government" | invite code + borrowed food-platform logos | group photo of unidentified people (pixelated), Colorado filing, claimed PT decree | `pg-mr.com`, the "company" site | `www.pgapp.work`: Play Protect badge, 4.9★, 325K+ downloads |

### Inspecting the code

The app is a **uni-app (DCloud)** H5 build with **64 routes**, many named in pinyin (`renwu` task, `jifen` points, `jijin` fund, `lhj` probably *laohuji* slot machine, `turntable`). All strings below are copied from `static/js/index.82aae029.js` (449,277 bytes, SHA-256 `c98671cb…5a230b`) with their byte offsets.

<img src="docs/img/inspect/01-job-guarantee.png" alt="Job Guarantee strings in the bundle">

<img src="docs/img/inspect/02-withdrawal.png" alt="COSCOIN tax excuse, Pajak, IFSC, USDT-TRC20">

### The backend, without logging in

<img src="docs/img/inspect/04-api-init.png" alt="Login/init config">

<img src="docs/img/inspect/05-social-proof.png" alt="205 notices in a fixed grade rotation">

`api.tpg199.com` and `pgapi.vip` return **byte-identical** `Login/init` responses (1,357 bytes): one backend behind two names. More endpoints and the full analysis: **[docs/technical-analysis.md](docs/technical-analysis.md)**.

### The hidden iframe

Line 1 of the page source, before any visible content:

<img src="docs/img/screens/07-view-source-hidden-iframe.png" alt="view-source: hidden iframe __c2frame">

<img src="docs/img/inspect/06-network.png" alt="Network requests on first load">

<img src="docs/img/inspect/07-loader.png" alt="Loader: developer comments and obfuscation fingerprints">

<img src="docs/img/inspect/08-coruna-traits.png" alt="Trait comparison with Coruna write-ups">

The same host also serves a **fake Cloudflare challenge** (`/cf-gate.js`), rendered here from the captured file:

<img src="docs/img/inspect/09-fake-cloudflare-gate.png" alt="Fake Cloudflare 'Verify you are human' page" width="640">

> [!NOTE]
> **What is and is not claimed.** The framework *matches the published descriptions* of Coruna's web framework (Google GTIG, cside) on every trait marked "match" in the table; its global name, salt and module names differ, which fits a different build of the same framework. No exploit was executed or retrieved; later stages are normally served only to vulnerable iOS Safari. Infection of any specific device is not claimed. The loader is **not** published here, only hashes and short excerpts.

---

## Infrastructure

```mermaid
flowchart TB
    subgraph CF["Cloudflare · same nameserver pair demi / woz"]
        T1["tpg199.com<br/>victim web app"]
        T2["tpg01.com<br/>byte-identical mirror<br/>(registered +4 s)"]
        API["api.tpg199.com = pgapi.vip<br/>ThinkPHP-style API"]
        WS["api.pgjob.net<br/>chat WebSocket"]
        LP["pg-mr.com<br/>'company' landing"]
        WEB["thepalateglobal.com<br/>'official site' (nginx 404)"]
        PV["www.pgapp01.vip<br/>promo video"]
        IF["8822102659.sfefsege88.shop<br/>hidden iframe · exploit framework<br/>fake Cloudflare gate"]
        HB["pg-palate.com → palateglobal88.com<br/>'employee handbook' PDFs"]
        SIB["in others' urlscan.io scans<br/>PG sites tpg120.com (clientHold) · pg-appa.com<br/>pg-palateglobal.com · differently branded atrclll.net"]
    end
    HB --> TG["Telegram channel THE_PALATE_GLOBAL<br/>WhatsApp channel"]
    T1 --> API
    T1 --> WS
    T1 --> PV
    T1 -. "hidden 0×0 iframe" .-> IF
    T2 -. "hidden 0×0 iframe" .-> IF
    SIB -. "indexed under the iframe host (urlscan)" .-> IF
    T1 --> OSS["Alibaba Cloud OSS · Singapore<br/>bucket pg1oss<br/>(referer-locked)"]
    T1 --> PLAY["www.pgapp.work<br/>fake Google Play page<br/>Amazon S3 + CloudFront"]
    T1 --> CS["oursupingyou.cc<br/>support chat<br/>(already clientHold)"]
    LP --> MAIL["Alibaba Mail · Singapore<br/>JOBS@ · HELLO@ · LEGAL@ · BUSINESS@<br/>pg-mr.com"]
    T1 --> DC["DCloud analytics<br/>AppID __UNI__FFB4B97"]
    style IF fill:#F04438,color:#fff,stroke:#F04438
    style T1 fill:#F5A524,color:#0B1220,stroke:#F5A524
```

| Domain | Role | Registered (UTC) | Registrar | Hosting |
|---|---|---|---|---|
| `tpg199.com` | victim web app | 2026-03-13 08:18:11 | GMO Internet (Onamae.com) | Cloudflare |
| `tpg01.com` | mirror, background image | 2026-03-13 08:18:15 | GMO Internet (Onamae.com) | Cloudflare |
| `pgapi.vip` | API (packaged app) | 2026-03-13 08:02:29 | Gname | Cloudflare |
| `pgjob.net` | chat WebSocket | 2017-01-20 (aged domain) | Gname | Cloudflare |
| `pg-mr.com` | "company" landing, mail | 2008-10-29 (aged domain) | Gname | Cloudflare · Alibaba Mail SG |
| `thepalateglobal.com` | "official website" in config | 2026-01-04 | Gname | Cloudflare (nginx 404) |
| `pgapp01.vip` | promo video (`video_url` on the home feed); the app itself on invite-code paths (urlscan.io) | 2026-04-03 | Gname | Cloudflare |
| `sfefsege88.shop` | hidden iframe, exploit framework | 2026-10-19 13:38:24 | Gname | Cloudflare |
| `palateglobal88.com` | serves the "employee handbook" PDFs | 2026-03-13 08:18:13 | GMO Internet (Onamae.com) | Cloudflare |
| `pg-palate.com` | handbook page; links to the PDFs, a Telegram and a WhatsApp channel | 2026-04-14 10:27:14 | Name SRS AB | Cloudflare |
| `tpg120.com` | sibling PG site (register page, per urlscan.io) | 2026-03-13 08:18:09 | GMO Internet (Onamae.com) | registry status clientHold by 1 Dec 2026 (reason not public) |
| `pg-palateglobal.com` | sibling PG site (per urlscan.io) | 2026-09-23 05:32:19 | Cosmotown | Cloudflare |
| `pg-appa.com` | sibling PG site on invite-code paths (per urlscan.io) | 2026-11-22 11:13:21 | GMO Internet (Onamae.com) | Cloudflare |
| `atrclll.net` | differently branded ("ATR") register page; same nameserver pair (per urlscan.io) | 2026-10-23 06:31:44 | Gname | Cloudflare |
| `pgapp.work` | fake Google Play install page | 2026-05-30 | Gname | AWS S3 + CloudFront |
| `oursupingyou.cc` | support chat link | 2026-05-09 | Dominet (HK) | suspended (clientHold) |
| `pg1oss.oss-ap-southeast-1.aliyuncs.com` | images, promo material | — | — | Alibaba Cloud OSS |

The web and API origin servers stay hidden behind Cloudflare: no unproxied subdomain, no leaking header, 2026 passive DNS shows only Cloudflare addresses. Full table, passive DNS history and geo checks: **[docs/infrastructure.md](docs/infrastructure.md)**. Machine-readable indicators: **[iocs/](iocs/)**.

---

## Timeline

| Date (UTC) | Event | Source |
|---|---|---|
| 2020-11-16 | Colorado entity 20201977681 formed, under the name **"TBI Venture"** | Colorado open data |
| 2022-04-01 | The entity becomes delinquent | Colorado open data |
| 2025-01-09 | Earliest backend content (`首页介绍`, "home intro") | `index/shouye` API |
| 2025-03-22 | "Regarding PG" article created | `Login/rules` API |
| 2025-12-30 | Two online filings, two minutes apart: delinquency cured, principal address changed, name corrected to **"The Palate Global Ltd"** | Colorado open data |
| 2026-01-04 | `thepalateglobal.com` registered | WHOIS |
| 2026-03-13 08:02 | `pgapi.vip` registered | WHOIS |
| 2026-03-13 08:18 | `tpg120.com` (:09), `tpg199.com` (:11), `palateglobal88.com` (:13) and `tpg01.com` (:15) registered | WHOIS |
| 2026-04-03 | `pgapp01.vip` (promo video host) registered | WHOIS |
| 2026-04-08 | Indonesian PT Perorangan "THE PALATE GLOBAL" registered (decree confirmed on the Ministry of Law's AHU e-service) | AHU |
| 2026-04-14 | `pg-palate.com` (handbook page) registered | WHOIS |
| 2026-05-30 | `pgapp.work` (fake Play page) registered | WHOIS |
| 2026-07-20 | Handbook PDF last modified | HTTP `Last-Modified` |
| 2026-09-23 | `pg-palateglobal.com` (sibling site) registered | WHOIS |
| 2026-09-27 | Press release distributed by the wire service GlobePRwire names `pg-mr.com` as the company site | [FinancialContent](https://www.financialcontent.com/article/globeprwire-2026-9-27-the-palate-global-advances-the-development-of-a-digital-dining-information-system) |
| 2026-10-05 | "Hard limit" rule dated in the iframe loader's comments (two weeks before the iframe host was registered) | loader source |
| 2026-10-19 | `sfefsege88.shop` (iframe host) registered | registry RDAP |
| 2026-10-23 | `atrclll.net` (differently branded register page, same nameserver pair) registered | WHOIS |
| 2026-11-21 – 30 | Seven public urlscan.io scans by other submitters of PG sibling sites and `atrclll.net`, indexed by urlscan under `sfefsege88.shop` | [urlscan.io](docs/infrastructure.md#independent-records) |
| 2026-11-22 | `pg-appa.com` (sibling site) registered | WHOIS |
| 2026-11-23 / 24 | "Building Blessings" and "Special Benefits" events published | `Login/rules` API |
| 2026-12-01 05:31 | Last registry update of `tpg120.com`; its status was clientHold when checked at 17:14 UTC on 2 December (reason not public) | WHOIS |
| 2026-12-01 16:50 | New promo image uploaded for a one-day recruiting event on 2 Dec | OSS `Last-Modified` |
| 2026-12-02 | This investigation; reports filed with 9 organisations | [takedown log](docs/takedown-log.md) |
| 2026-12-02 17:16 – 17:25 | The scheme's public URLs saved to the Wayback Machine | [snapshots](docs/infrastructure.md#wayback-machine-snapshots) |
| 2026-12-02 17:50 / 17:55 | `tpg199.com` and `tpg01.com` submitted to urlscan.io; both scans are indexed under `sfefsege88.shop` | [urlscan.io](docs/infrastructure.md#independent-records) |

---

## Method and ethics

- **Passive only.** Public pages, public API calls an anonymous visitor's browser makes anyway, WHOIS/RDAP, DNS, certificate transparency, passive DNS. No account was created, no login, no form submitted to the scam, no scanning or load on its servers.
- **The exploit framework was decoded statically** (base64 and XOR layers) and never executed. Its next stages were not requested.
- **Victims are not identified.** This case started because someone close to me had joined; nothing about any participant appears here. Masked numbers in the API data are masked further.
- **Third parties are protected.** Names of individuals that appear in the scam's documents, a group photo of unidentified people, and QR codes are redacted. Real brands shown (Cloudflare, Google Play, TripAdvisor and others) are victims of impersonation, not participants.
- **Withheld:** the full app bundle and the iframe loader (hashes and excerpts only), and original unredacted images. They are kept, with SHA-256 hashes, for the authorities.

Full method, tools and limits: **[docs/methodology.md](docs/methodology.md)**.

---

## Repository layout

```
tpg199-scam-investigation/
├── README.md                     this page
├── report/                       PDF report (English)
├── docs/
│   ├── scheme.md                 how the scam works, grades, promo material, fake legitimacy
│   ├── technical-analysis.md     web app, backend API, hidden iframe, fake Cloudflare gate
│   ├── infrastructure.md         domains, hosting, passive DNS, geo checks
│   ├── takedown-log.md           what was reported where, and why scanners said "no threats"
│   ├── methodology.md            tools, ethics, redaction, limits
│   ├── untuk-korban.md           panduan untuk korban (Bahasa Indonesia)
│   └── img/                      screenshots, code cards, redacted promo images
├── evidence/                     API captures, HTTP headers, WHOIS/DNS, SHA256SUMS
├── iocs/                         indicators (CSV, JSON)
└── tools/                        passive status checker, hash verifier
```

## Verify it yourself

```bash
# Re-check every indicator (DNS, HTTP status, bundle hash, Komdigi TrustPositif, Google Safe Browsing)
bash tools/check-status.sh

# Verify the evidence files have not changed since capture
bash tools/verify-evidence.sh
```

Runs on macOS, Linux and Windows (WSL or Git Bash). Needs `curl`, `dig` and `python3`. Both scripts only read public data.

---

## Ringkasan (Bahasa Indonesia)

**PG / The Palate Global (tpg199.com) adalah penipuan berkedok lowongan kerja.** Anda "diterima" sebagai karyawan tetap, tetapi harus mengisi saldo dan membayar **Jaminan Kerja** lebih dulu. Penghasilan utamanya dari **merekrut orang lain** (komisi bawahan Tim A/B/C). Kode aplikasinya sendiri sudah menyiapkan alasan "penarikan menunggu verifikasi pajak 72 jam". Selain itu, setiap halamannya diam-diam memuat **iframe tersembunyi yang cocok dengan kit peretas iPhone "Coruna"**.

Kalau Anda atau keluarga sudah terlanjur ikut: **berhenti isi saldo, jangan merekrut, update iPhone, segera lapor ke bank dan IASC OJK.** Panduan lengkap ada di **[docs/untuk-korban.md](docs/untuk-korban.md)**.

---

## Disclaimer

This is an independent, good-faith security and fraud analysis built from publicly reachable material, published to warn potential victims and to support takedown. Statements about the operators are limited to what the evidence shows; where something is inferred, the text says so. Company registrations mentioned exist on public registers; whether their named officers or founders have any role in the scheme, act as nominees or have had their names borrowed is unknown, and their names are therefore redacted. Who filed the December 2025 Colorado documents is not on the public record, and the people who originally formed the entity are not suggested to be involved. Corrections: open an issue or reach me through [ksatriabintangsamudra.com](https://ksatriabintangsamudra.com).

Text and images © 2026 Ksatria Bintang Samudra, licensed [CC BY 4.0](LICENSE). Scripts in `tools/` are MIT.
