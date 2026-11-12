# Drusti AI — MVP Product Requirements Document
Version: 1.0 | Date: 2026-11-11 | Status: MVP specification; implementation must be verified

## 1. Product overview
**Product:** Drusti AI — *Your digital eyes against fraud.*
**Platform:** Android mobile application. **Geographic focus:** Odisha, India.
**Mission:** Identify potential digital fraud warning signals in eligible SMS notifications, links, QR destinations and manually pasted emails; communicate evidence and limitations in English/Odia; guide independent verification and official reporting.
**Primary users:** Android users in Odisha, including Odia speakers and people new to digital finance. Use plain language, do not assume digital literacy.

## 2. Problem and value proposition
Scam messages exploit urgency, authority, fake KYC requirements, OTP requests, payment demands and misleading links. A useful response needs to be timely, evidence-based, accessible, and point to an independently sourced official channel, not an attacker-supplied link. This is a prototype, not a certified anti-fraud service.

## 3. MVP dates and constraints
- Build, integrate and validate: **November 11–14, 2026**.
- **November 15: submission only**; no new development, training, or presentation redesign.
- Four people × 4h30m focused work per day; separate 45-minute team meeting.
- Single repository: `pratikshyamuduli/Drusti-AI`; branches: `app-frontend`, `app-backend`, `ai-sh`, `ai-de`; PRs reviewed before merge to `main`.
- Android physical-device demonstration; use synthetic messages and URLs such as `.example`.

## 4. MVP features (exact roadmap IDs)
### Distinctive MVP features
- **#02 Independent Verification Assistant:** show curated, independently checked official sites and purpose; no attacker-supplied contacts as verification.
- **#03 Odia-First Fraud Explanation:** curated reviewed Odia/English phrases, English fallback; no untested free-form translation claim.
- **#04 Evidence-Aware Fraud Analysis:** separate observed signals from uncertainty; no risk level is proof of fraud/safety.
- **#10 False-Positive Correction:** user-selected 'Incorrect Detection', 'Missed Scam', 'App Problem' or 'Suggestion' opens an email draft for user review and optional sending; never auto-retrain.
### Core MVP features
- **#11** Opt-in eligible SMS-app notification monitoring, not SMS inbox or phone-wide access.
- **#12** Android system notifications for elevated concern, subject to OS/device restrictions.
- **#13** SMS text warning engine: English TF-IDF + LogisticRegression baseline plus transparent Indian scam rules, evaluated honestly; local Kotlin alert heuristic is separate.
- **#14** Structural phishing URL checks for pasted links and URLs extracted from supported SMS, QR and email channels.
- **#15** User-initiated QR camera decoding; web URLs reuse URL detector; non-URLs report content type/limitations.
- **#17** Manually pasted email subject/body; inspect text and extracted URLs. No inbox integration.
- **#18** Indian scam-pattern cues: KYC, OTP, courier, job, prize, electricity and digital arrest.
- **#19** Concern classification `low`, `medium`, `high`, `unable_to_assess`; not a fraud probability.
- **#20** Explainable triggered signals and corresponding reasons, no invented evidence.
- **#21** English and Odia user-visible copy, reviewed translations and fallback.
- **#22** Context-sensitive safety steps (do not share OTP; verify using independently sourced channel; report suspected fraud).
- **#24** Firebase email/password signup/signin, verification, reset, logout, validation and client cooldown.
- **#25** Manual URL and email input forms.
- **#26** Official cybercrime reporting shortcuts to `https://cybercrime.gov.in/`, `https://sancharsaathi.gov.in/`, and contextual helpline `1930` guidance.
- **#27** Static understandable Help and User Guide.
- **#28** Privacy/permission transparency and revocation instructions.
- **#29** User-initiated Contact Us email draft.
- **#30** Accessible interface (labels not only colors, contrast, font scaling and large touch targets).
- **#31** About / Meet the Team with consented photos and verified links (P2, not at cost of P0).
- **#32** Authenticated FastAPI integration, validation, rate limits and privacy-conscious errors.

## 5. Priority / cut order
**P0 never cut:** verified-account access; real Android supported SMS notification → local warning while another app is open; SMS+URL evidence and reasons; independently verified guidance; physical-device demo.
**P1 next:** QR camera, manually pasted email, Odia/English explanations, mistake feedback, official reporting/help/privacy.
**P2 last:** team page and polish. All listed features remain MVP commitments; clearly disclose anything incomplete.

## 6. Key user stories and acceptance criteria
1. As a new user, I can sign up, verify email, sign in, reset password and log out through actual Firebase operations; protected API rejects unverified/invalid tokens.
2. As a consenting Android user, I can learn what notification access permits, grant it in settings and revoke it. With a supported SMS app that posts readable notification text, a synthetic suspicious SMS can trigger a separate Drusti Android warning while another app is foregrounded. Denial and hidden previews are explained, not misrepresented.
3. As a user, tapping the warning opens the app. Local heuristic warnings are labeled as preliminary; remote detailed analysis may be unavailable offline.
4. As a user, I can paste a web URL or scan a URL QR and see a risk classification, actual triggered reasons, uncertainty and safe next actions, without automatically opening the destination.
5. As a user, I can paste email subject/body and optionally sender and see text and link indicators; no inbox is scanned.
6. As a user, I can switch English/Odia for reviewed warnings and guidance; untranslated strings fall back clearly.
7. As a user, I can independently open a verified official portal and optionally create a mistake/contact email draft without silently attaching my messages.
8. As a user, I can always see `unable_to_assess` rather than 'Safe' when analysis fails.

## 7. Explicit non-goals for Nov 11–14
No WhatsApp/inbox monitoring; no automatic email access; no calls, voice, deepfakes, browser extension, PDF/APK/attachment inspection, UPI recipient verification, campaign clustering, fraud-history database, community reports or full offline trained-ML inference. The instant *Kotlin rules* function locally, but that is not the future offline-ML feature.

## 8. Success measures and truthful reporting
- Pass/fail/untested results for real phone user-flow matrix.
- Actual held-out SMS precision, recall, F1, confusion matrix; do not invent a score. URL cases: held-out results/false-positive notes.
- Evidence: screenshots with masked private info, recorded real device demo, API test logs, dataset citations and code PR approvals.
- Finished APK or permitted installable artifact, HTTPS backend, 3-minute demo, slides and abstract by Nov 14.

## 9. Open decisions / unknowns (do not assume)
- Android application package ID and Firebase project ID: record after team agreement.
- Actual approved support email and consented team profile links: supply before release.
- Deployed HTTPS API base URL: pending in Nov 11 `API_CONTRACT.md`.
- Final curated official verification entries and last-checked dates: backend owner must verify.
- Exact implemented database collections: no persistent analysis history is required.

## 10. Definition of Done
- [ ] App and backend run together on physical Android device
- [ ] P0 workflows visibly work, limitations documented
- [ ] Correct Firebase authorization and permission behavior
- [ ] All offered manual channel tests pass or are honestly listed as incomplete
- [ ] Test reports, documentation, branch/PR evidence exist
- [ ] Final build, demo and submission assets frozen Nov 14
