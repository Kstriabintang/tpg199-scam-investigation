# How the scheme works

[← back to README](../README.md)

PG presents itself as **The Palate Global**, "the restaurant review and dining information brand of The Palate Global Ltd". In the app you are not a customer, you are an **employee**. That framing does most of the work: people who would never "invest" in a stranger's platform will pay a "job guarantee" to secure a job.

## The loop

1. **Invitation.** Registration requires an invite code (`Silakan masukkan kode undangan`). Every participant is recruited by someone they know.
2. **Top up.** `Isi Saldo` takes bank transfer, QR payment or USDT-TRC20. The app config fixes the USDT rate (`"usdt_rate":"97"`) and lists TRC20 as the deposit network.
3. **Pay the Job Guarantee.** You choose a grade and confirm *"Anda akan membayar Jaminan Kerja sebesar Rp {price} untuk bergabung dengan {grade}."* ("You will pay a Job Guarantee of Rp {price} to join {grade}.") If the balance is short: *"saldo Anda tidak mencukupi untuk membayar Jaminan Kerja. Harap isi saldo Anda terlebih dahulu."*
4. **Daily tasks.** The "work" is rating restaurants: the home feed's `goodslist` holds restaurant photos hot-linked from TripAdvisor's CDN, each paying **Rp 2.100**. A task cap (*"Tugas hari ini sudah selesai, silakan ambil besok."*, "Today's tasks are done, come back tomorrow") keeps people returning.
5. **Recruiting.** Income that matters comes from the people you bring in: a cash reward per recruit, a "Lucky Box", and a commission on your downline's upgrades, three levels deep.
6. **Withdrawal.** The withdrawal form shows a `Pajak` (tax) line. When the operators decide to stop paying, the excuse is already in the code.

## Grades and rewards

The home feed names 13 levels: **Intern, JR1–JR3, SR1–SR3, CR1–CR3 and FE1–FE3**. The "referral reward" ticker uses six of them, and the amount it shows for each never changes:

| Grade | "Referral reward" shown | Times in the ticker (of 205) |
|---|---|---|
| JR1 | Rp 65.520 | 19 |
| JR2 | Rp 207.200 | 38 |
| JR3 | Rp 638.400 | 40 |
| FE1 | Rp 1.719.200 | 36 |
| FE2 | Rp 4.487.000 | 36 |
| FE3 | Rp 11.463.200 | 36 |

A real referral programme paying real people would show varied amounts and timestamps. This one is a table, replayed. ([API card](img/inspect/05-social-proof.png))

## The recruiting engine, in their own words

The "Special Benefits" promotion uploaded to the scam's image bucket on **1 December 2026 16:50 UTC**, for a one-day event on **2 December 2026**:

<img src="img/promo-public/special-benefits-2026-12-02.jpg" alt="Special Benefits: recruit an intern, team A/B/C bonus" width="420">

- "Recruit an intern to join JR1: get Rp 51.200 + 1 Lucky Box"; JR2: Rp 238.000 + 2 boxes; JR3: Rp 735.000 + 3 boxes; "+ an additional 14 % recruitment bonus".
- "Upgrade Subsidy": JR1→JR2 Rp 232.000, JR2→JR3 Rp 723.800, JR1→JR3 Rp 961.600.
- "Recommenders can receive a bonus based on the rank difference before and after their subordinate members' level upgrade **(Team A 10 % – Team B 5 % – Team C 2 %)**."
- "As a partner of the Indonesian government…" and "we will always work with the Indonesian government and authorities".

Pay to join, earn from recruits, earn more when recruits pay more, three levels deep: the defining structure of a pyramid scheme, financed by deposits (Ponzi). A one-day "event" every few days adds urgency.

## The promises

From the promo article "Why do you need to pay a Job Guarantee deposit?" (captured from the same bucket):

<img src="img/promo-public/job-guarantee-why.jpg" alt="Why establish the Job Guarantee system" width="420"> <img src="img/promo-public/job-guarantee-promise-and-upgrade.jpg" alt="Promise of fund security, flexible upgrades" width="420">

- "The Guarantee always remains the personal property of the employee."
- "Withdrawable anytime … request a full refund of the guarantee."
- "Automatic renewal and refund" after one year.
- "When you choose to join a higher level, **you must first pay the guarantee for that higher level in full**."

The refund promise keeps people in; the upgrade rule moves more of their money in. The app's own code, meanwhile, carries the message for the day refunds stop:

> *"Karena besarnya dana yang terlibat dalam acara umpan balik Thanksgiving ini, **COSCOIN** perlu membayar pajak dan menunggu departemen pajak memverifikasi pembayaran … Departemen pajak akan menerapkan mode baru **72 jam** T+2…"*
>
> "Because of the large funds involved in this Thanksgiving feedback event, COSCOIN must pay tax and wait for the tax department to verify the payment … a new 72-hour T+2 review mode…"

COSCOIN is not PG. The text was carried over from an earlier scam built on the same kit. ([code card](img/inspect/02-withdrawal.png))

## How it looks legitimate

| Claim or device | What the evidence shows |
|---|---|
| "As a partner of the Indonesian government" (home pop-up, promo images) | No basis was found. Indonesia's OJK and Komdigi have been notified. |
| "Approval from the Indonesian government", PT Perorangan "THE PALATE GLOBAL" registered 8 April 2026, Central Jakarta, capital Rp 500.000.000 | A decree image with a QR code is shown in-app. It was not verified. A PT Perorangan is a sole-founder micro company that is registered online; even if real, it says nothing about the legality of collecting deposits. The founder's name is redacted here. [image](img/promo-public/indonesia-branch-claim-redacted.jpg) |
| "The Palate Global Ltd", Colorado, established 16 Nov 2020, "registered capital 100 million USD", HQ "1500 N Grant St Ste R, Denver", office "8 Duncannon Street, London" | Colorado's open business data does list **The Palate Global Ltd**, entity **20201977681**, formed **2020-11-16**, status "Good Standing", principal address **8 Duncannon Street, London**. The Denver address is that of its **registered agent, Quicker Business Solutions Inc.**, not a headquarters. A state filing costs little and proves no business activity. Whether the entity is controlled by the operators or its name is borrowed is unknown. [image](img/promo-public/articles-of-association-redacted.jpg) |
| "A subsidiary of The Food Group, a globally recognised culinary platform" | No such parent is identified anywhere in the material. |
| Logos of real food platforms on the login and register pages (Tripadvisor, DoorDash, Eater, OpenTable, Deliveroo, Glovo and others) | Presented as partners. These brands are being used without any sign of a relationship. |
| `www.pgapp.work`: "PG · Verified by Play Protect · 4.9★ · 114K reviews · 325K+ downloads · Editors' Choice · Instal Cepat" | A Google Play look-alike hosted on Amazon S3 + CloudFront. There is no Play listing behind it. [screenshot](img/screens/06-fake-google-play.jpg) |
| A group photo of smiling staff under the PG logo ("About PG") | The people in it are not identified; the photo is pixelated here because there is no reason to think they are connected. |
| "Prevent online fraud" article in the app's news feed | A scam warning its users about scams is a common trust device. |

## Why people stay

- The deposit is called a guarantee and promised back, so leaving feels like losing it.
- Early small withdrawals, referral rewards credited to the in-app wallet, and a ticker of other people's "rewards" make the balance feel real.
- Upgrades are cheaper "today only".
- The recruiter is a friend or relative, which makes doubts personal.

Next: [technical analysis →](technical-analysis.md)
