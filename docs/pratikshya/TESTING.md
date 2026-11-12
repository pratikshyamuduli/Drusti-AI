# Drusti AI — MVP Testing Plan
Version: 1.0 | Release gate: Nov 14, 2026

## 1. Testing objectives
Prove observable behavior on a **real Android phone**, demonstrate the API contract, measure actual detector performance, confirm errors/permissions/security and accurately state limitations. Passing unit tests alone does not prove Android background warnings.

## 2. Test commands (run in actual project directories)
```bash
# Python backend or AI folder with activated virtualenv
python -m pytest
# FastAPI startup command must reflect implemented entrypoint; check backend README

# Flutter project mobile/
flutter analyze
flutter test
flutter build apk
flutter run
```
Check Python imports and pinned dependencies. Avoid claiming a test passed unless a person or CI actually ran it.

## 3. Android acceptance matrix (record PASS / FAIL / NOT TESTED, device and OS)
| Test | Expected observable result | Status |
|---|---|---|
| Firebase registration, verified sign-in | Actual Firebase operations; verified account can access protected API | NOT TESTED |
| Password reset and logout | Reset email requested; session cleared | NOT TESTED |
| Notification access opt-in | Android settings route and actual permission state shown | NOT TESTED |
| Synthetic suspicious SMS while Maps/browser open | Readable SMS-app notification triggers separate Drusti warning | NOT TESTED |
| Phone locked | Alert visibility recorded as observed; OS may restrict it | NOT TESTED |
| Benign SMS and duplicate | No unreasonable high warnings/repeat spam | NOT TESTED |
| Permission denied/revoked or preview hidden | Clear limitation, no crash, manual workflows available | NOT TESTED |
| Network disabled | Local Kotlin heuristic may warn, detailed remote analysis unavailable | NOT TESTED |
| Manual suspicious and benign URL | Actual evidence and safe-action labels; no safety guarantee | NOT TESTED |
| QR with URL | Same URL endpoint used; decoded destination never auto-opened | NOT TESTED |
| QR with non-web/UPI | Neutral 'not assessed as website URL'; no UPI validation claim | NOT TESTED |
| Pasted email with embedded URL | Text and link indicators accurately reflected | NOT TESTED |
| English/Odia toggle and text scaling | Reviewed strings, accessible focus and no clipped content | NOT TESTED |
| Mistake report/contact | Opens draft only after user action; no private auto-attachment | NOT TESTED |
| Help/privacy/report links | Navigation works; independently checked official URLs | NOT TESTED |

## 4. Backend contract tests
- Public `GET /health` → JSON `{"status":"ok"}`.
- Swagger docs list `/health`, `/api/analyze/text`, `/api/analyze/url`, `/api/verification`.
- Text sources `sms|email`, URL sources `manual|sms|qr|email` accepted only with correct field types and token.
- Analysis response includes `risk_level`, `scam_type`, `signals`, `reasons`, `safe_actions`, `limitations` with proper types.
- Missing/invalid Firebase ID token → 401; unverified email → 403; oversized body → 413; invalid fields → 422; throttling → 429; auth outage → 503 when applicable.
- False positive test: benign official links should not be declared proven safe/fraudulent.
- No raw message payloads/tokens in logs, traces or exception output.
- App displays unable-to-assess behavior on network/API error, not 'Safe'.

## 5. Shakti SMS/email ML validation
- Train on documented public UCI SMS Spam Collection with labels **ham/spam**, not assumed safe/fraud.
- Remove duplicates, consider template/group leakage, keep unseen holdout, record split/random seed and actual dataset size.
- Evaluate precision, recall, F1, confusion matrix and errors on English held-out data; do not publish unmeasured accuracy.
- Use separate synthetic India/Odia tests (KYC, OTP, courier, electricity, prize, job, digital arrest, benign alternatives); do not use these to claim population-level Odia performance.
- Validate `analyze_text(text, source, subject="")` outputs actual risk/signals/reasons; email subject/body behavior covered.
- Record model version, provenance, limitations and false positives in a short model card.

## 6. Debashree URL/XAI tests
- Use synthetic `.example` benign/suspicious cases and, when appropriate, reviewed raw URLs from UCI PhiUSIIL for **offline** lexical study only.
- Test IP host, `@` userinfo, long host, punycode, excessive subdomains, suspicious lure words, encoded strings, bad scheme, whitespace, very long URL, empty value, duplicate links.
- Only assert domain lookalike when against curated verified official entry, and never infer authenticated sender from pasted email.
- Each rule must map to defensible reason. `extract_urls(text)` trims punctuation, deduplicates and does not browse destinations.
- On held-out cases report actual pass/fail and false-positive notes; don't invent detection rate.

## 7. Evidence and release acceptance
By end Nov 14 save: real-phone screen recording/alert screenshot, signed-in/permission/QR/email/mistake flow evidence, API pytest output, ML metrics/limitations, verified source register, reviewed PR/commit proof, HTTPS endpoint smoke test, APK or accepted build, final slides/abstract/3-minute video. Nov 15 only submit the frozen bundle.

## 8. Definition of Done
- [ ] Relevant tests passed on final integrated version
- [ ] Physical-device SMS alert tested honestly
- [ ] Protected API rejects invalid and unverified identities
- [ ] Disabled/offline/permission denied state confirmed
- [ ] No secret or real personal-content leak
- [ ] English/Odia and screen accessibility checked
- [ ] Known limits and unfinished features written clearly
- [ ] Team leads review final PRs and sign off



## November 11 — Final Frontend Testing

**Developer:** Pratikshya Muduli  
**Git branch:** app-frontend  
**Flutter:** 3.47.1  
**Dart:** 3.13.1  
**Firebase project:** drusti-ai-4444  
**Application ID:** org.drustiai.mobile  
**Test device:** Pixel 6a Android Emulator  
**Android API:** [Enter actual emulator API]

### Development Environment
- Flutter SDK: Installed
- Dart SDK: Installed
- Firebase CLI: Installed
- FlutterFire CLI: Installed
- Java and Gradle: Configured

### Automated Verification
- Flutter analysis: PASS
- Flutter tests: PASS
- Android debug APK build: PASS
- Installation in Android emulator: PASS

### Firebase Authentication
- Email/Password provider enabled: PASS
- Google provider enabled: PASS
- Email registration: PASS
- Email verification: PASS
- Email login: PASS
- Password reset: PASS
- Google Sign-In: PASS
- Logout: PASS

### Main Navigation
- Home: PASS
- Link: PASS
- QR: PASS
- Email: PASS
- Settings: PASS

### Design
- Light theme: PASS
- Dark theme: PASS
- Responsive layout: PASS

### Known Limitations
- AI detection APIs are not yet connected.
- QR scanning is not yet verified as implemented.
- Android notification monitoring remains pending.
- Onboarding acknowledgement is not persistent.
- Full end-to-end integration testing is pending.
- Physical Samsung device installation failed through ADB.

### Development Environment Follow-up
November 12 Priority #1:
- Investigate low C: drive storage.
- Investigate high RAM usage and Android Studio freezing.
- Review Gradle and Android SDK storage locations.
- Review Kotlin/Android Gradle Plugin compatibility warnings.

### Notes
Record any actual emulator, Firebase, or build errors here.
Do not mark an untested task as passed.
