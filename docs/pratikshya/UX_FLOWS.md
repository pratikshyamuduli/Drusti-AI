# Drusti AI — MVP UX Flows
Version: 1.0 | Applies to physical Android demo, Nov 11–14 2026

## Global UX principles
Manual URL/QR/email workflows require active initiation. Readable SMS-app notification checking is opt-in, scoped to approved SMS app packages. Never automatically open a decoded or suspicious destination. All results have loading, success, empty and error/uncertainty states; server failures must never display 'Safe'.

## Flow A — Register / verify / sign in
1. Open app → Welcome → Create Account.
2. Enter email/password; validate form without logging credentials.
3. Firebase Authentication creates account, issues verification email. Show 'Check your inbox' and 'Resend verification' affordance, subject to safe cooldown.
4. User verifies email. Refresh/reload user state; require verified email for protected API access.
5. Sign in with verified email/password → Home. If unverified, explain verification rather than claiming complete access.
6. Forgot Password → Firebase reset email; do not reveal whether address exists beyond Firebase's supported privacy behavior.
7. Settings → Logout → clear client session and return to welcome.
**Failures:** bad network, invalid password, expired verification link, too many attempts. Show actionable non-sensitive errors.

## Flow B — Notification permission onboarding
1. Home shows explicit opt-in explanation: app reads eligible notification title/text from selected supported SMS app; does **not** read entire SMS inbox, WhatsApp or other phone screens.
2. User taps 'Open Android Notification Access Settings'. Android controls permission grant; request Android 13+ notification publishing permission separately when necessary.
3. Return and recheck actual permission state before claiming 'Enabled'. Explain how to revoke.
4. If denied, manual URL/QR/email still work; screen shows 'SMS notification monitoring unavailable'.
5. If SMS preview hides text or default app does not post readable notifications, explain the limitation.

## Flow C — Automatic supported SMS warning
1. With opt-in permission, physical Android receives a **synthetic** SMS and default SMS app posts a readable notification.
2. Kotlin `NotificationListenerService` filters permitted SMS-app package(s), excludes Drusti's own notifications, extracts readable title/text when available, avoids duplicate processing.
3. Lightweight **local Kotlin rules** inspect suspicious-language/URL clues. If elevated concern, app posts separate Android alert (respecting OS permission/channel and battery behavior). This is NOT trained offline ML.
4. User taps alert → app opens a suitable context/results view and asks for/uses permitted authentication and network analysis when available.
5. Backend text analysis plus linked URL analysis returns evidence-based fields; UI shows concern, reasons, safe actions and uncertainty.
**Failure states:** listener disabled, no preview, SMS app unsupported, duplicate, OS blocks alerts, user signed out, network unavailable, server rejected request. Do not falsely claim monitoring succeeded; local warning may function without remote analysis.

## Flow D — Manually check a URL
1. Home → Check a Link.
2. Paste URL; show validation hint; never fetch/open it to 'preview'.
3. Tap Analyze; obtain valid Firebase ID token and send `POST /api/analyze/url` with `source=manual`.
4. Show `low|medium|high|unable_to_assess`, triggered signals/reasons, limitations, safe actions. Official verification must be separately sourced.
**Empty:** prompt to paste a link. **Invalid:** explain URL format. **Offline/401/429/503:** explain inability to assess; safe retry instructions.

## Flow E — Scan QR
1. Home → Scan QR → explain camera access; user explicitly initiates scanning.
2. Ask camera permission only while scanning. Handle denial with settings guidance.
3. Decode one payload, debounce duplicates, DO NOT open it.
4. If `http`/`https` URL, submit to `POST /api/analyze/url` with `source=qr` and show normal URL result.
5. If non-web payload, display a neutral type + 'Not assessed as a website URL'. In particular, do not validate a UPI recipient or infer payment safety.
**Failure:** camera unavailable, unreadable QR, unsupported format, internet unavailable.

## Flow F — Manually paste email
1. Home → Check an Email.
2. User optionally enters subject, sender, and pastes body. Explain no Gmail/Outlook account connection.
3. Tap Analyze → `POST /api/analyze/text` with `source=email`, `text=body`, `subject`, `sender`.
4. Backend applies Shakti text cues and Debashree URL extraction/analysis to links, when available; UI identifies text versus link evidence without asserting sender verification.
5. Show combined concerns, triggered reasons, uncertainty, safe steps.
**Failure:** missing body, oversize, network error, links malformed, sender absent. Plain pasted sender does not establish SPF/DKIM/DMARC.

## Flow G — Result and independent verification
1. Every result shows readable concern label and what actual detectors observed.
2. Offer English/Odia reviewable strings; do not invent untranslated reasons.
3. 'Verify Independently' opens a curated directory from `GET /api/verification`; distinguish official institutional verification and cybercrime reporting.
4. Only user tap launches an official URL; sanitize and use explicitly curated verified addresses.
5. For serious urgency show 'Do not share OTP/password/UPI PIN', 'Do not pay under pressure', 'Contact the institution through its official app/website'.

## Flow H — Report a mistake / contact
1. Result → Report a Mistake; choice: Incorrect Detection / Missed Scam / App Problem / Suggestion.
2. Optional user-written description; do **not** auto-attach SMS, pasted email, phone number, scanned links or credentials.
3. Open device email composer addressed to team-approved support email; user reviews and chooses Send or Cancel. Never say 'Report submitted' until email is actually sent/confirmed.
4. Settings → Contact uses the same user-approved draft behavior.

## Flow I — Help, privacy, reporting and about
1. Settings → Language (English/Odia) → immediately update supported UI copy.
2. Settings → Help → step-by-step notification access/QR/link/email instructions and reasons alerts may be absent.
3. Settings → Privacy → collected content, optional transmission, nonretention policy, permissions and revocation.
4. Settings → Report Cybercrime → independently verified `https://cybercrime.gov.in/`; suspicious communication → `https://sancharsaathi.gov.in/`; display contextual 1930 guidance.
5. Settings → About → team profiles only with approved photos/links; if missing, omit unverified hyperlinks.
