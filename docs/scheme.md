# How the scheme works

[← back to README](../README.md)

PG presents itself as **The Palate Global**, "the restaurant review and dining information brand of The Palate Global Ltd". In the app you are not a customer, you are an **employee**. That framing does most of the work: people who would never "invest" in a stranger's platform will pay a "job guarantee" to secure a job.

## The loop

1. **Invitation.** Registration requires an invite code (`Silakan masukkan kode undangan`). Every participant is recruited by someone they know.
2. **Top up.** `Isi Saldo` takes bank transfer, QR payment or USDT-TRC20. The app config fixes the USDT rate (`"usdt_rate":"97"`) and lists TRC20 as the deposit network.
3. **Pay the Job Guarantee.** You choose a grade and confirm *"Anda akan membayar Jaminan Kerja sebesar Rp {price} untuk bergabung dengan {grade}."* ("You will pay a Job Guarantee of Rp {price} to join {grade}.") If the balance is short: *"saldo Anda tidak mencukupi untuk membayar Jaminan Kerja. Harap isi saldo Anda terlebih dahulu."*
4. **Daily tasks.** The "work" is rating restaurants: the home feed's `goodslist` holds restaurant photos hot-linked from TripAdvisor's CDN, paying **Rp 2.100 per task** to an anonymous visitor (the Intern rate); the handbook's per-task rate rises with the grade, to Rp 5.400 at JR3 (table below). A task cap (*"Tugas hari ini sudah selesai, silakan ambil besok."*, "Today's tasks are done, come back tomorrow") keeps people returning.
5. **Recruiting.** Income that matters comes from the people you bring in: a cash reward per recruit, a "Lucky Box", and a commission on your downline's upgrades, three levels deep.
6. **Withdrawal.** The withdrawal form shows a `Pajak` (tax) line, and the code holds a withdrawal-delay notice left over from a deployment branded COSCOIN ([below](#the-promises)).

## Grades and rewards

The handbook's guarantee table lists 13 levels, in this order: **Intern, JR1–JR3, FE1–FE3, CR1–CR3, SR1–SR3**.

### What each grade pays in, and what it is promised

From page 11 of the 22-page *Buku Pegangan Karyawan PG* (employee handbook), linked from `pg-palate.com` and served from `palateglobal88.com`. The PDF itself is withheld (SHA-256 `04970cd8f266a1f168f502f3da93c9367e973107d2c0f09a523728ee49746466`).

<img src="img/promo-public/handbook-p11-guarantee-table.jpg" alt="Handbook page 11: Jaminan Kerja and promised income per level" width="640">

| Grade | Jaminan Kerja (deposit), Rp | Tasks a day | Promised a day, Rp | Promised for "365 days" (their column), Rp |
|---|---|---|---|---|
| Intern | 0 | 5 | 10.500 | – |
| JR1 | 468.000 | 6 | 13.320 | 4.861.800 |
| JR2 | 1.480.000 | 12 | 42.600 | 15.549.000 |
| JR3 | 4.560.000 | 25 | 135.000 | 49.275.000 |
| FE1 | 12.280.000 | 35 | 401.800 | 146.657.000 |
| FE2 | 32.050.000 | 60 | 1.098.000 | 400.770.000 |
| FE3 | 81.880.000 | 90 | 2.865.600 | 1.045.944.000 |
| CR1 | 230.500.000 | 120 | 8.234.400 | 3.005.556.000 |
| CR2 | 633.800.000 | 160 | 23.048.000 | 8.412.520.000 |
| CR3 | 1.655.000.000 | 220 | 63.654.800 | 23.234.002.000 |
| SR1 | 3.642.000.000 | 250 | 145.680.000 | 53.173.200.000 |
| SR2 | 7.285.000.000 | 300 | 303.540.000 | 110.792.100.000 |
| SR3 | 13.115.000.000 | 360 | 570.218.400 | 208.129.716.000 |

These are the table's promises, not payments anyone is known to have received. On its own figures, a JR3 member who deposits Rp 4.560.000 is promised 10.8 times that in a year, about 3 % of the deposit every day (arithmetic on the table), for rating 25 restaurant photos a day. A promised return of this size on a deposit is a standard warning sign of a Ponzi scheme, and here it comes from the scheme's own document.

### The "referral reward" ticker

The ticker on the home page uses six grades. Each notice shows exactly 14 % of that grade's deposit (for example 638.400 = 14 % × 4.560.000), the "additional 14 % recruitment bonus" of the promo below. A fixed rate would give one amount per grade for real payouts too, so the amounts alone prove nothing. The order does:

| Grade | "Referral reward" shown | Times in the ticker (of 205) |
|---|---|---|
| JR1 | Rp 65.520 | 19 |
| JR2 | Rp 207.200 | 38 |
| JR3 | Rp 638.400 | 40 |
| FE1 | Rp 1.719.200 | 36 |
| FE2 | Rp 4.487.000 | 36 |
| FE3 | Rp 11.463.200 | 36 |

- The first **119** notices follow one rotation, **FE1 → JR2 → FE3 → JR3 → FE2 → JR1**, without a single break. The next 80 repeat the same rotation without JR1 (16 rounds). The last six are JR2, JR3, JR2, JR3, JR3, JR3.
- FE1, FE2 and FE3 appear **exactly 36 times each**, although their deposits run from Rp 12.280.000 to Rp 81.880.000.
- No notice has a date or a time.

Real sign-ups do not arrive in a fixed rotation, in equal numbers across grades whose deposits differ almost sevenfold. The ticker is a generated list, replayed. Anyone can check the order in the published [masked API capture](../evidence/api/api.tpg199.com_index_shouye.masked.json). ([API card](img/inspect/05-social-proof.png))

## The recruiting engine, in their own words

The "Special Benefits" promotion uploaded to the scam's image bucket on **1 December 2026 16:50 UTC**, for a one-day event on **2 December 2026**:

<img src="img/promo-public/special-benefits-2026-12-02.jpg" alt="Special Benefits: recruit an intern, team A/B/C bonus" width="420">

- "Recruit an intern to join JR1: get Rp 51.200 + 1 Lucky Box"; JR2: Rp 238.000 + 2 boxes; JR3: Rp 735.000 + 3 boxes; "+ an additional 14 % recruitment bonus".
- "Upgrade Subsidy": JR1→JR2 Rp 232.000, JR2→JR3 Rp 723.800, JR1→JR3 Rp 961.600.
- "Recommenders can receive a bonus based on the rank difference before and after their subordinate members' level upgrade **(Team A 10 % – Team B 5 % – Team C 2 %)**."
- "As a partner of the Indonesian government…" and "we will always work with the Indonesian government and authorities".

**Assessment.** Pay to join, earn from recruits, earn more when recruits pay more, three levels deep: that is the structure of a pyramid scheme. With no visible revenue other than members' deposits, payouts can only come from deposits, which makes it a Ponzi scheme as well. A one-day "event" every few days adds urgency.

## The promises

From the promo article "Why do you need to pay a Job Guarantee deposit?" (captured from the same bucket):

<img src="img/promo-public/job-guarantee-why.jpg" alt="Why establish the Job Guarantee system" width="420"> <img src="img/promo-public/job-guarantee-promise-and-upgrade.jpg" alt="Promise of fund security, flexible upgrades" width="420">

- "The Guarantee always remains the personal property of the employee."
- "Withdrawable anytime … request a full refund of the guarantee."
- "Automatic renewal and refund" after one year.
- "When you choose to join a higher level, **you must first pay the guarantee for that higher level in full**."

The refund promise keeps people in; the upgrade rule moves more of their money in. The app's own code, meanwhile, still carries a leftover withdrawal-delay notice from another platform:

> *"Karena besarnya dana yang terlibat dalam acara umpan balik Thanksgiving ini, **COSCOIN** perlu membayar pajak dan menunggu departemen pajak memverifikasi pembayaran … Departemen pajak akan menerapkan mode baru **72 jam** T+2…"*
>
> "Because of the large funds involved in this Thanksgiving feedback event, COSCOIN must pay tax and wait for the tax department to verify the payment … a new 72-hour T+2 review mode…"

COSCOIN is not PG. On 9 January 2024 the Securities Division of Washington State's Department of Financial Institutions issued a Statement of Charges against **Coscoin LLC**, a crypto-trading platform (Order No. S-23-3671-23-SC01, [PDF](https://dfi.wa.gov/documents/securities-orders/S-23-3671-23-SC01.pdf)). The document quotes, in English, a near-identical notice as something the Coscoin platform posted: *"due to the large amount of funds involved in this Thanksgiving feedback event, COSCOIN needs to pay taxes and wait for the tax department to verify the payment … The tax department will implement the new [72-hour T+2] mode to review the user's withdrawal application!"* It also states that none of the known investors had been able to withdraw since late November 2023. A Statement of Charges sets out the regulator's allegations. The UK's Financial Conduct Authority lists Coscoin as an unauthorised firm ([warning](https://www.fca.org.uk/news/warnings/coscoin-wwwcoscoinscom)). The near-identical text shows that PG's code reuses Coscoin's notice; that both run on the same kit is the likeliest explanation, not proven. In PG's bundle the text is the body of a "Team Leader Responsibilities" modal (English copy at byte offset ~378,617, with an extra closing sentence about team-leader duties); whether PG shows it to anyone is unknown. ([code card](img/inspect/02-withdrawal.png))

## How it looks legitimate

| Claim or device | What the evidence shows |
|---|---|
| "As a partner of the Indonesian government" (home pop-up, promo images) | No basis was found. Indonesia's OJK and Komdigi have been notified. |
| "Approval from the Indonesian government": PG "registered THE PALATE GLOBAL Indonesia branch" on 8 April 2026, Central Jakarta, capital Rp 500.000.000 | Indonesia's Ministry of Law e-service (AHU) confirms decree AHU-A001959.AH.01.30.Tahun 2026: a Perseroan Perorangan named THE PALATE GLOBAL, founder's statement dated 8 April 2026, registered at a coworking address in Central Jakarta, declared capital Rp 500.000.000, business codes KBLI 70209 (other management consultancy) and 73100 (advertising); the decree classes it as a micro business. So the company exists, but not as described: a Perseroan Perorangan is a company founded and owned by a single Indonesian individual, not a branch of a foreign one, and registering it is a company filing, not a licence to take money from the public. Whether the founder has any role in the scheme, acts as a nominee, or had their identity used is unknown; the name is redacted here. [image](img/promo-public/indonesia-branch-claim-redacted.jpg) |
| "The Palate Global Ltd", Colorado, established 16 Nov 2020, "registered capital 100 million USD", HQ "1500 N Grant St Ste R, Denver", office "8 Duncannon Street, London" | Colorado's open business data lists entity **20201977681**, formed **2020-11-16 under the name "TBI Venture"** and delinquent from 1 April 2022. On **30 December 2025** two online filings, two minutes apart, cured the delinquency, changed the principal address (now **8 Duncannon Street, London**) and corrected the name to **The Palate Global Ltd**. Five days later `thepalateglobal.com` was registered. "Established 2020" is true of the entity, not of the brand: someone renamed a dormant company to the brand's name in December 2025, and who did it is not on the public record. The people who formed TBI Venture are not suggested to be involved. The Denver address belongs to the **registered agent, Quicker Business Solutions Inc.**, not a headquarters. A state filing costs little and proves no business activity. [image](img/promo-public/articles-of-association-redacted.jpg) · [register history](../evidence/dns-whois/colorado_entity_20201977681_history.json) |
| "A subsidiary of The Food Group, a globally recognised culinary platform" | No such parent is identified anywhere in the material. |
| A press release, "The Palate Global Advances the Development of a Digital Dining Information System", 27 September 2026 | Distributed by the wire service GlobePRwire and syndicated by [FinancialContent](https://www.financialcontent.com/article/globeprwire-2026-9-27-the-palate-global-advances-the-development-of-a-digital-dining-information-system), which marks it as "third-party content". A press release, not press coverage. It names `pg-mr.com` as the company website, which ties the landing page to the brand in the operators' own words. |
| Logos of real food platforms on the login and register pages (Tripadvisor, DoorDash, Eater, OpenTable, Deliveroo, Glovo and others) | Presented as partners. These brands are being used without any sign of a relationship. |
| `www.pgapp.work`: "PG · Verified by Play Protect · 4.9★ · 114K reviews · 325K+ downloads · Editors' Choice · Instal Cepat" | A Google Play look-alike hosted on Amazon S3 + CloudFront. There is no Play listing behind it. [screenshot](img/screens/06-fake-google-play.jpg) |
| A group photo of smiling staff under the PG logo ("About PG") | The people in it are not identified; the photo is pixelated here because there is no reason to think they are connected. |
| "Prevent online fraud" article in the app's news feed | A scam warning its users about scams is a common trust device. |

Context, not proof: Indonesian online media described Palate Global as a Ponzi scheme in October and November 2026 ([faktanews24.com](https://faktanews24.com/26/10/teknologi/review-aplikasi-palate-global-apakah-investasi-makanan-ini-aman-atau-modus-penipuan-skema-ponzi/), [warta-kota.com](https://warta-kota.com/waspada-modus-penipuan-aplikasi-palate-global-pg-kenali-skema-ponzi-berkedok-restoran/)). Neither cites a regulator or names `tpg199.com`.

## Why people stay

- The deposit is called a guarantee and promised back, so leaving feels like losing it.
- Early small withdrawals, referral rewards credited to the in-app wallet, and a ticker of other people's "rewards" make the balance feel real.
- Upgrades are cheaper "today only".
- The recruiter is a friend or relative, which makes doubts personal.

Next: [technical analysis →](technical-analysis.md)
