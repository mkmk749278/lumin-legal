# Privacy Policy

**Effective date:** 2026-05-20
**Last updated:** 2026-12-24

This Privacy Policy explains how Lumin ("we", "us") collects, uses, stores, and protects information when you use the Lumin application for Android or its web version (together, the "App") and the related signal-delivery services (the "Service"). By using the App you consent to the practices described below.

## 1. Who we are

Lumin is operated by an individual developer based in India. The App and Service are provided as a personal project; there is no incorporated company at this time. For all privacy inquiries, data deletion requests, or other matters under this policy, contact **mulakapati446@gmail.com**.

## 2. Information we collect

We collect only the information needed to operate the App and Service:

### 2.0 Browsing without an account (guest)
You can open the App and browse closed signals, market data and charts without creating an account. To do this the App signs you in with an **anonymous identifier** issued by Firebase Authentication. It is a random ID: it does not contain or reveal your phone number, name, or any other contact detail, and we create no account record for it. We ask for a phone number only when you choose to create an account (for example, to see live signals or to trade).

### 2.1 Account information
- Mobile phone number — used for sign-in via Firebase Authentication (OTP-based), only when you create an account.
- Display name, country, timezone, preferred currency — collected during sign-up to personalise the App.
- Telegram chat identifier — only if you link Telegram to receive a one-time sign-in code. Signals are shown in the App and sent as push notifications. We do not deliver signals through Telegram.

### 2.2 Binance API key information *(only if you opt into auto-execution)*
If — and only if — you choose to enable server-side auto-execution on your Binance Futures account, you provide us a Binance API key. This key:

- Must be **trade-enabled** (for placing futures orders)
- Must have **withdrawals DISABLED** (our connect-time validation rejects keys with withdrawals enabled)
- Must be **IP-whitelisted** to our execution server

We **never** receive or store funds, custody assets, or hold private keys to any wallet. Your funds remain in your Binance account at all times. The API key is a revocable trade-authorisation token, not a custody instrument.

The API key is encrypted using Google Cloud KMS envelope encryption at the point of receipt, and is only decrypted in memory by an isolated signing service when it signs a request to the exchange for you, such as placing or cancelling an order or reading your futures balance and positions. Plaintext keys are never written to disk, logs, or error traces.

### 2.2A CoinDCX API key information *(only if you choose CoinDCX)*
If you choose CoinDCX as your trading platform, you provide a CoinDCX API key and secret. They are encrypted and handled exactly as a Binance key is (above). With the key we also store:

- your **confirmation** that the key cannot withdraw and is bound to our server's IP, when you gave it, and the server IP shown to you — because CoinDCX does not let us verify those settings ourselves;
- your trading-platform choice, margin currency (INR or USDT) and maximum leverage;
- a record of each CoinDCX trade placed for you (symbol, side, size, prices, fees, result and the reason it closed).

### 2.3 Trading activity
- Signals dispatched to you, with outcome (placed / rejected / skipped) and the exchange's error code if rejected.
- Per-user preferences: position notional, leverage cap, max concurrent positions, symbol allowlist.
- Order placement events: timestamp, symbol, direction, qty, status.
- Futures balance, positions and order status read from your connected exchange account, so we can manage your trades and show them to you.
- Paper-trading (simulated) trades and results.

### 2.4 Subscriptions and referrals
- Google Play purchase records — when you subscribe, we receive a purchase token, the plan you bought, its status and its expiry date. We verify these with Google to unlock your plan. We never receive your card or other payment-method details.
- Web purchase records — an order reference, the plan, the amount and the payment status.
- Free-trial and referral records — whether you used a free trial, your invite code, which accounts joined with it, and any rewards or commission you earned. If you claim a commission, you also give us the payout details needed to pay you.

### 2.5 Technical information
- Your IP address — used to keep the Service secure and limit abuse — and the country it indicates, used to enforce regional availability of the auto-execution feature.
- Push notifications — the App uses Firebase Cloud Messaging, which gives your device a token held by Google. We send notifications to topics ("signals" and "alerts"), not to individual devices, and we do not store your device token. You can turn each topic off in the App.
- Service logs — records of requests, sign-ins and errors on our server, used to run and debug the Service.

The App does not include a crash-reporting or usage-analytics tool.

### 2.6 What we DO NOT collect
- Your exchange password or 2FA codes (we never see these — you create the API key on Binance or CoinDCX directly).
- Wallet private keys or seed phrases.
- Precise device location.
- Contacts, call history, SMS messages.
- Photos, files, or other on-device content beyond what you explicitly enter into the App.

## 3. How we use the information

- **Account information** — to authenticate you, personalise the App and provide customer support.
- **Exchange API key (Binance or CoinDCX)** — to place and manage orders on your account for signals or trades you have turned on or requested, and to read the related balance and positions, with safety caps (including a position-size cap, rate limits and a global kill switch).
- **Trading activity** — to surface the Recent Activity card in the App, debug issues, and generate the aggregate signal-quality reports we use to improve the Service.
- **Subscriptions and referrals** — to unlock the plan you bought, give referral rewards and pay commissions.
- **Technical information** — to send notifications, keep the Service secure, fix problems and enforce regional availability per Section 9.

We do **not** use your personal information for advertising, do not sell it to third parties, and do not share it with marketing networks.

## 4. Legal basis (GDPR / UK GDPR)

Where you are located in the UK or EU, our legal bases for processing are:
- **Performance of a contract** — most processing (delivering signals, executing orders) is necessary to provide the Service you signed up for.
- **Consent** — the consent gate inside the App captures your affirmative consent to first-launch terms; you may withdraw consent by deleting your account.
- **Legitimate interest** — keeping the Service secure, preventing abuse and fixing problems, balanced against your privacy.

## 5. Sharing your information

We share information with the following services only to the extent necessary:

- **Google (Firebase Authentication, Firebase Cloud Messaging, Cloud KMS, Cloud Firestore)** — sign-in, push notifications, encryption-key management, and storage of encrypted keys and trading records.
- **Binance** — orders and account reads using the API key you provided. The App also loads public market prices and charts directly from Binance, so Binance can see your device's IP address even if you have not connected an account.
- **CoinDCX** — orders and account reads, if you chose CoinDCX (using the API key you provided).
- **Google Play** — subscription purchases in the Android app. We receive a purchase token from Google Play and verify it with Google to confirm which tier you bought; Google Play's own privacy policy governs the payment itself.
- **NOWPayments** — cryptocurrency purchases on the web version of the App. We send NOWPayments an order reference (an internal account number and the tier you chose) and the amount due. You pay on NOWPayments' own page, and any information you give them there (for example a refund address or email) is handled under NOWPayments' privacy policy.
- **Cloudflare** — carries traffic between the App and our server and tells us the country of the connection.
- **Hosting and backup providers** — our server runs on a rented server, and encrypted backups are stored with GitHub.
- **Telegram** — delivers a sign-in code, only if you linked Telegram. We also use Telegram for internal alerts about new sign-ups, key connections, trials and payments. These contain an internal account number and a masked phone number, never the full number.

We do not share your information with any other third party except where legally compelled (e.g. valid court order).

## 6. Data retention

- **Account information** — kept while your account is active. Deleting your account in the App immediately removes your profile and preferences from our main database. Your sign-in record is deleted within 30 days.
- **Binance API key** — deleted immediately upon account deletion or when you disconnect Binance in the App.
- **CoinDCX API key** — deleted immediately upon account deletion or upon removal in the App (Trading platform → Remove key). Removal is refused while a CoinDCX trade is still open, so its stop is never orphaned; the stop and target of any trade open at account deletion stay on CoinDCX, where they were placed.
- **Trading activity history** — kept while your account is active, then deleted within 30 days of account deletion. Aggregated signal statistics that do not identify you may be kept.
- **Purchase and commission records** — kept after account deletion for as long as needed for tax, accounting, refunds and fraud prevention.
- **Encrypted backups** — deleted data can remain in backups for up to 30 more days before they are replaced.
- **Telegram alerts to us** — the masked alerts described in Section 5 can remain in our Telegram history.

## 7. Your rights

You may exercise the following rights:

- **Access** — request a copy of the personal data we hold about you.
- **Correction** — request correction of inaccurate data.
- **Deletion** — request deletion of your account and associated data, either via **Account → Delete account** in the App or by emailing mulakapati446@gmail.com. The in-app option revokes your API keys and removes your profile immediately; the remaining records are deleted as described in Section 6. Email requests are completed within 30 days.
- **Portability** — request a machine-readable export of your data.
- **Object** — object to processing based on legitimate interest.

If you are in the UK or EU, you also have the right to lodge a complaint with your national data protection authority.

## 8. Security

We follow industry-standard practices:

- All network traffic uses TLS 1.2+.
- Binance and CoinDCX API keys are encrypted with Google Cloud KMS (envelope encryption); plaintext keys never persist to disk and never appear in logs or error traces.
- The signing service that decrypts keys to place orders is isolated on its own Unix socket and is the only process with KMS Decrypt permission.
- Per-user blast-radius caps (symbol allowlist, position-size cap, rate limit, global kill switch) bound damage in the unlikely event our infrastructure is compromised.

No security measure is perfect. You are responsible for the security of your own exchange account — including ensuring the API key you provide has withdrawals disabled and is restricted to our server's IP address. For a CoinDCX key this rests entirely on the confirmation you give when connecting.

## 9. Regional availability

The auto-execution feature is not offered in every region, to comply with local financial regulations. It is NOT available in the United States, China or Bangladesh, and we may restrict it in further regions. The signals-viewer feature is available in all regions where the App is distributed via Google Play.

## 10. Children

The App is intended for users aged 18 and older. We do not knowingly collect information from children under 18. If you believe a child under 18 has provided us with personal information, contact us and we will delete it.

## 11. Changes to this policy

We may update this Privacy Policy from time to time. The "Last updated" date at the top reflects the most recent change. Material changes will be notified to users on the App's first-run welcome screen (you will be shown it again and asked to acknowledge the updated terms before continuing).

## 12. Contact

For all privacy inquiries, including data access / correction / deletion requests:

**mulakapati446@gmail.com**
