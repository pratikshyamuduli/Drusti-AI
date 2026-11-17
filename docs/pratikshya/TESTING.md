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

---

---

# November 12, 2026 — Frontend Android, Firebase and Offline Testing

**Project:** Drusti AI
**Developer:** Pratikshya Muduli
**Role:** Flutter Frontend and Android Integration
**GitHub Branch:** `app-frontend`
**Repository:** https://github.com/pratikshyamuduli/Drusti-AI
**Primary Test Device:** Android Emulator (`emulator-5554`)
**SMS Application:** Google Messages (`com.google.android.apps.messaging`)

## 1. Testing Objectives

The purpose of this testing was to verify the existing Flutter application, Firebase authentication, Android SMS notification listener, privacy-safe handling of protected notifications, offline behavior and readiness for backend integration.

Testing used the Android emulator, synthetic messages and the existing verified Firebase test account.

## 2. Development Environment

- Flutter application configured: PASS
- Firebase authentication configured: PASS
- Android emulator connected: PASS
- Flutter application launches on emulator: PASS
- Existing frontend navigation available: PASS
- GitHub development branch: `app-frontend`

The final static analysis, automated tests and APK build are checked separately at the end of the work session.

## 3. Firebase Authentication Testing

| Test Case | Result |
|---|---|
| Email/password registration | PASS |
| Email verification | PASS |
| Sign in using verified test account | PASS |
| Invalid sign-in handling | PASS |
| Password reset flow | PASS |
| Google Sign-In | PASS |
| Logout | PASS |
| Returning to the authenticated application | PASS |

**Security note:** The test account password, Firebase ID token and authentication headers are not included in the documentation or GitHub commits.

## 4. Flutter Navigation and Interface Testing

| Test Case | Result |
|---|---|
| Home screen navigation | PASS |
| Link screen navigation | PASS |
| QR screen navigation | PASS |
| Email screen navigation | PASS |
| Settings screen navigation | PASS |
| Local URL format validation | PASS |
| Local email text input | PASS |
| Light theme | PASS |
| Dark theme | PASS |
| Basic layout and navigation behavior | PASS |

**Scope clarification:** URL format validation is not the same as AI scam detection. The existing QR tab opening successfully is not proof of a functioning QR camera scanner. The existing Email tab accepting text is not proof that remote email analysis has been integrated.

## 5. Android SMS Notification Monitoring

**Test application:** Google Messages
**Default SMS package:** `com.google.android.apps.messaging`
**Device:** `emulator-5554`

### Notification Listener Results

| Test Case | Result |
|---|---|
| Notification listener receives Google Messages callbacks | PASS |
| Default SMS app recognized | PASS |
| Ongoing notifications safely skipped | PASS |
| Sensitive notification redaction detected | PASS |
| Protected SMS content safely skipped | PASS |
| Empty notification content safely skipped | PASS |
| Notification access permission testing | PASS |
| Permission-disabled behavior testing | PASS |
| Background callback testing | PASS |
| Automatic scam warning from readable SMS content | NOT VERIFIED |

### Recorded Logcat Evidence

Command used:

`adb -s emulator-5554 logcat -d -s DrustiSMS:D "*:S"`

Observed entries included:

- `Notification received. Source=com.google.android.apps.messaging`
- `Redaction detected=true`
- `Skipped: Android protected sensitive notification content`
- `Redaction detected=false`
- `Notification structure: titleLength=0, template=, messageCount=0, textLength=0, category=msg`
- `Extracted fields: bigText=0, normalText=0, textLines=0, messagingLines=0`
- `Extraction source=None`
- `SMS notification detected. HasText=false, Length=0`
- `Skipped: no readable text`

### Interpretation

The listener successfully receives SMS-app notification callbacks. When Android marks notification contents as sensitive, the listener detects the redaction and does not attempt to analyze inaccessible content.

In other callbacks, no readable message fields are available, so the listener correctly skips processing.

This behavior confirms notification-listener operation and privacy handling. It does not prove that automatic scam classification or warning display works for readable SMS content.

## 6. Offline Functionality Testing — Step 17

**Result: PASS**

The emulator was disconnected from Wi-Fi and mobile data during testing.

| Test Case | Result |
|---|---|
| Drusti AI opens without internet | PASS |
| Home screen accessible offline | PASS |
| Link screen accessible offline | PASS |
| QR screen accessible offline | PASS |
| Email screen accessible offline | PASS |
| Settings screen accessible offline | PASS |
| Local URL input works offline | PASS |
| Local email input works offline | PASS |
| SMS notification listener receives offline callbacks | PASS |
| Protected notification handling works offline | PASS |
| Unavailable backend request handled without a false success message | PASS |
| Internet connection restored after testing | PASS |

### Offline Test Commands

Disable network:

`adb -s emulator-5554 shell svc wifi disable`

`adb -s emulator-5554 shell svc data disable`

Clear logs:

`adb -s emulator-5554 logcat -c`

Send a synthetic SMS:

`adb -s emulator-5554 emu sms send 5559062 "Offline SMS notification test"`

Read listener logs:

`adb -s emulator-5554 logcat -d -s DrustiSMS:D "*:S"`

Restore network:

`adb -s emulator-5554 shell svc wifi enable`

`adb -s emulator-5554 shell svc data enable`

### Offline Testing Conclusion

The tested local Flutter screens and Android notification callbacks continued operating offline. Network-dependent backend functionality did not falsely report successful verification when connectivity was unavailable.

This does not establish that every scam-detection feature operates offline.

## 7. Firebase-Protected Backend Integration

**Hosted Backend:** https://drusti-ai-backend.onrender.com

**Protected Endpoint:** `GET /api/verification`

The frontend verification workflow uses the currently signed-in, email-verified Firebase test account. A Firebase ID token is acquired within the application and transmitted through the HTTPS Authorization header.

The token must never be printed, copied into documentation or shared through chat.

**Result recording rule:** The exact HTTP status code and whether the official directory was returned must be taken from the actual verification test. Do not report HTTP 200 or a populated directory unless observed.

**Backend authentication status:** Record the actual result from the Settings verification test before reporting completion to Srusti.

## 8. Known Limitations and Pending Integration

1. Android may redact SMS notification text before the app can read it.
2. Automatic SMS scam classification and alert display have not been demonstrated with readable notification content.
3. A working QR camera scanning and decoded-URL analysis flow has not yet been established by frontend testing.
4. Local link-format validation is not a remote URL-risk assessment.
5. Local email text preparation is not a completed backend AI analysis.
6. Full Flutter-to-FastAPI text and URL analysis integration requires separate end-to-end verification.
7. Real-device background SMS warning behavior requires separate evidence; successful emulator callback tests must not be described as a successful physical-device warning demonstration.

## 9. Privacy and Security Notes

- Synthetic SMS messages were used for testing.
- No Firebase ID token should be committed or shared.
- No test-account password should be committed or shared.
- No raw private SMS or email content should be placed in GitHub documentation.
- Android-protected notification contents were skipped.
- Backend failures must not be displayed as a guarantee that a URL or message is safe.

## 10. Overall Testing Conclusion

The existing Flutter frontend, Firebase authentication, main navigation, Android notification callback handling, permission behavior and tested offline functionality have been verified through the completed test steps.

Android notification redaction remains an operating-system limitation. The completion of local frontend tests does not imply that automatic SMS warnings, QR scanning or full AI backend integration have been demonstrated.

Final Flutter analysis, automated tests, debug APK compilation and GitHub verification are performed after documentation updates.

---

---

# November 13, 2026 — Frontend Integration Testing Update

**Developer:** Pratikshya Muduli  
**Branch:** `app-frontend`  
**Status:** Development and integration progressed; final Day 3 acceptance remains partially pending.

## 1. Integration Environment

- Flutter Android application: Drusti AI
- Android application ID: `org.drustiai.mobile`
- Development device: Android emulator (`emulator-5554`)
- Authentication: Firebase Authentication
- Backend: `https://drusti-ai-backend.onrender.com`
- API protection: Firebase ID-token authentication

## 2. Confirmed Live API Evidence

### SMS Analysis

- Endpoint: `POST /api/analyze/text`
- Source: `sms`
- Synthetic input: `Your bank KYC will be blocked. Share your OTP immediately.`
- HTTP result: 200
- Returned risk: High
- Scam type: `credential_theft`
- Observed signals: `otp_request`, `kyc_account_threat`, `urgency_pressure`
- Six-field response contract: PASS
- Flutter parsing: PASS
- Flutter result display: PASS

### URL Analysis

- Endpoint: `POST /api/analyze/url`
- Source: `manual`
- Synthetic input: `https://example.com/verify`
- HTTP result: 200
- Returned risk: Medium
- Scam type: `unknown`
- Observed signal: `credential_or_urgency_words`
- Six-field response contract: PASS
- Flutter parsing: PASS
- Flutter result display: PASS

### Protected Verification

- Endpoint: `GET /api/verification`
- HTTP result: 200
- Authentication: PASS
- Official directory content and individual link acceptance: separately tested where evidence is available

## 3. Six-Field Response Contract

Verified fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The tested live SMS and manual URL responses contained these six fields, and Flutter parsed and displayed their results.

## 4. Frontend Acceptance Matrix

| Test | Result | Notes |
|---|---|---|
| Five-tab application navigation | Previously verified | Home, Link, QR, Email, Settings |
| Firebase authentication | Previously verified | Verified test account |
| Protected verification API | PASS | HTTP 200 |
| Developer live SMS analysis API | PASS | HTTP 200, six fields |
| Developer live URL analysis API | PASS | HTTP 200, six fields |
| Normal Link-tab analysis | NOT YET RECORDED | Record results of latest user-facing test |
| Invalid URL handling | NOT YET RECORDED | Record latest test |
| Normal Email-tab analysis | NOT YET RECORDED | Record latest test |
| Safety Center and official links | NOT YET RECORDED | Record latest navigation and link results |
| Feedback email draft | NOT YET RECORDED | Record latest test |
| English/Odia acceptance | NOT YET RECORDED | Record actual reviewed coverage |
| Help/privacy/accessibility | NOT YET RECORDED | Record actual test results |
| QR camera scanning | PENDING | Intentionally deferred |
| QR URL analysis | PENDING | Intentionally deferred |
| QR non-URL handling | PENDING | Intentionally deferred |
| QR camera permission tests | PENDING | Intentionally deferred |
| Automatic SMS warning from readable notification | NOT VERIFIED | Google Messages redaction/empty text issue |
| Physical Samsung APK installation | BLOCKED | Google Play Protect warning |

## 5. Automated Flutter Checks

Record actual terminal results in:

- `docs/pratikshya/nov13_flutter_analyze.txt`
- `docs/pratikshya/nov13_flutter_test.txt`
- `docs/pratikshya/nov13_test_results.txt`

Do not claim the commands passed until the actual outputs have been reviewed.

## 6. Known Issues and Limitations

1. QR camera and QR analysis testing are deferred.
2. Google Play Protect has blocked installation of the release APK on a Samsung phone.
3. The Android notification listener receives SMS-app callbacks, but automatic warnings based on readable Google Messages notifications are not yet verified.
4. Backend API success does not prove that all normal user-facing submission screens work.
5. A signed APK does not guarantee Play Protect approval.
6. URL indicators are cautionary signals, not proof of fraud.
7. No raw personal messages or Firebase ID tokens are included in testing evidence.

## 7. Day 3 Status

**Partially completed.** Authenticated SMS/URL API integration and six-field parsing are verified. QR testing is intentionally pending, and other acceptance items must retain their actual statuses. Documentation and development work may be committed without claiming full end-to-end feature acceptance.
