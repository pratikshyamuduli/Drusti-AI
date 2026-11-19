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

---

---

# November 14, 2026 — Android Release and Frontend Acceptance Report

**Developer:** Pratikshya Muduli  
**Role:** Team Lead — Flutter Frontend and Android Integration  
**GitHub Branch:** `app-frontend`  
**Status:** November 14 carryover documented; full APK release acceptance remains blocked  
**Execution evidence:** November 14–18, 2026

## 1. Testing Environment

- Project: Drusti AI
- Android application ID: `org.drustiai.mobile`
- Flutter project: `mobile/`
- Emulator: Android emulator (`emulator-5554`)
- Physical device: Samsung Android phone
- Authentication: Firebase Authentication
- Backend: `https://drusti-ai-backend.onrender.com`
- Full build: Signed release APK with Android notification listener
- Temporary build: `Drusti-AI-Temporary-Test.apk`, without notification-listener registration

The temporary build is a reduced-functionality installation and QR demonstration build. Its successful installation does not establish that the full-featured APK is installable.

## 2. Release Signing Verification

Previously confirmed:

- Android release signing keystore created: PASS
- Release-signing configuration completed: PASS
- Incorrect Windows keystore path corrected: PASS
- Full release APK generated: PASS
- APK Signature Scheme v2 verification: PASS
- Number of signers: 1
- Original notification-listener declaration packaged: PASS

The full-featured APK was inspected and found to contain:

- `DrustiNotificationListener`
- `android.permission.BIND_NOTIFICATION_LISTENER_SERVICE`

The inspected full-featured APK did not request direct `READ_SMS` or `RECEIVE_SMS` permissions.

A later signature-verification attempt encountered an unset PowerShell `$apksigner` variable. That error does not establish an APK-signing failure. Fresh signature evidence should be recorded when the verification command is rerun successfully.

## 3. Full-Featured APK

**APK SHA-256:**

`A8A60E938EF8C94760A2ED600ED3C9BC2D502FC039D210E6A7648342DB55BEE8`

- Notification listener: PRESENT
- APK hash calculated: PASS
- Packaged listener declaration inspected: PASS
- VirusTotal analysis: 0/67 security vendors flagged the file
- Samsung installation: BLOCKED in earlier Google Play Protect attempts
- Automatic SMS monitoring on physical Samsung device: NOT VERIFIED

VirusTotal's zero-detection result does not guarantee that an APK is safe or that Google Play Protect will permit installation.

## 4. Temporary APK — Samsung Installation

**Filename:** `Drusti-AI-Temporary-Test.apk`

**SHA-256:**

`999F07A068E809328F532AF68B4FF31D3C3E9B54A416815124C24421DD6391D1`

Results confirmed by developer:

- Signed release build: PASS
- APK signature verification: PASS
- Notification listener excluded: Confirmed for temporary build
- Samsung installation: PASS
- Firebase sign-in: PASS
- Home screen: PASS
- Home navigation: PASS
- Link tab navigation: PASS
- Email tab navigation: PASS
- Settings navigation: PASS
- Automatic SMS notification monitoring: DISABLED IN THIS BUILD

The temporary APK demonstrated successful installation and operation of supported non-SMS-monitoring features on a physical Samsung device.

## 5. QR Feature — Samsung Physical-Device Testing

**Build:** Temporary signed APK without notification-listener registration

### Test A — Website QR Code

Input:

`https://example.com/verify`

Results:

- QR camera scanning: PASS
- URL decoded successfully: PASS
- Website URL identification: PASS
- Decoded URL displayed: PASS
- QR analysis result screen displayed: PASS

Observed analysis output:

- Risk level: Medium concern
- Scam type: `unknown`
- Signal: `credential_or_urgency_words`
- Observed reasons: Displayed
- Suggested safe actions: Displayed
- Limitations: Displayed

The user-facing result was consistent with the previously verified URL-analysis response.

### Test B — Non-Web QR Code

Input:

`DRUSTI-AI-QR-TEST`

Results:

- QR content decoded: PASS
- Non-web content identified: PASS
- Non-web content not assessed as a website URL: PASS

Observed message:

"Non-web content. Not assessed as a website URL."

### Test C — QR Analysis Consent

- Consent checkbox available: PASS
- Consent required before QR URL analysis: PASS
- Analysis without checking consent: Blocked as confirmed by developer

**QR acceptance conclusion:** All tracked QR camera, decoding, result-display, non-web handling and consent-enforcement tests passed on the Samsung device.

This is acceptance of the QR workflow on the temporary APK, not acceptance of the full-featured SMS-monitoring release.

## 6. Firebase Authentication and Navigation

**Device:** Samsung Android phone  
**Build:** Temporary signed release APK

- Firebase sign-in: PASS
- Home navigation: PASS
- Link navigation: PASS
- Email navigation: PASS
- Settings navigation: PASS

All five confirmed authentication/navigation checks passed.

## 7. Normal User-Facing Link Analysis

**Device:** Android emulator  
**Workflow:** Normal Link tab, not developer-only API button

The normal manual URL analysis result screen was displayed successfully.

Observed output:

- Risk level: Medium concern
- Scam type: `unknown`
- Signal: `credential_or_urgency_words`
- Observed reasons: PASS
- Detected signals: PASS
- Suggested safe actions: PASS
- Limitations: PASS

**Normal Link result display: PASS**

**Invalid URL handling (`not-a-valid-url`): NOT YET CONFIRMED**

## 8. Normal Email Analysis

**Device:** Android emulator  
**Workflow:** Pasted Email analysis

Observed result:

- Risk level: High concern
- Scam type: `credential_theft`
- OTP request signal: PASS
- Urgency pressure signal: PASS
- URL-specific signal displayed: PASS
- Observed reasons: PASS
- Suggested safe actions: PASS
- Limitations: PASS

Observed signals:

- `otp_request`
- `urgency_pressure`
- `credential_or_urgency_words`

An observed reason identified an embedded link and described verification/urgency indicators in the URL.

**Normal Email analysis result display: PASS**

**Embedded URL-specific indicators displayed: PASS**

**Direct proof of the internal URL detector function call: NOT SEPARATELY VERIFIED**

**Controlled comparison with/without URL: NOT YET CONFIRMED**

**Empty Email submission handling: NOT YET CONFIRMED**

## 9. Safety Center and Independent Verification

**Device:** Android emulator

Confirmed interface elements:

- Safety and Verification screen displayed: PASS
- Independent verification guidance displayed: PASS
- Official verification directory displayed: PASS
- National Cyber Crime Reporting Portal entry displayed: PASS
- RBI Complaint Management System entry displayed: PASS
- Cybercrime reporting shortcut displayed: PASS
- Sanchar Saathi / Chakshu entry displayed: PASS
- 1930 helpline guidance displayed: PASS

Displayed official domains included:

- `cybercrime.gov.in`
- `cms.rbi.org.in`
- `sancharsaathi.gov.in`

**External browser-opening checks for all four entries: NOT YET CONFIRMED**

The directory's presence is verified, but the individual external-link actions must not be marked PASS until actually tested.

## 10. Feedback / Report a Mistake

Current implementation:

- Feedback entry point available: PASS
- Opens email application: PASS
- Separate False Alarm / Missed Scam / App Problem category selector: NOT IMPLEMENTED

Further confirmation required:

- Prefilled email draft: NOT YET CONFIRMED
- User-controlled Send action: NOT YET CONFIRMED
- No automatic submission of private content: NOT YET CONFIRMED

The MVP must require user approval for sending feedback. No hidden upload of raw user messages is permitted.

## 11. English/Odia Language Interface

**Device:** Android emulator

Observed:

- English interface displayed: PASS
- Odia language option available: PASS
- Odia option can be selected: PASS
- Selected-language checkmark displayed: PASS
- Full Settings screen translation: INCOMPLETE
- Detailed Odia explanations: English fallback displayed
- Odia-script scam analysis through frontend: NOT TESTED IN THIS SESSION

The Settings screen remained largely in English after selecting Odia. The application explicitly described Odia interface headings as preliminary and backend explanations as using English fallback.

**Conclusion:** Language selection works, but full Odia localization is incomplete.

This does not establish whether the separate Odia risk-classification backend works.

## 12. Android SMS Notification Listener

**Device:** Android emulator  
**SMS source:** Google Messages  
**Execution date:** November 18, 2026

Confirmed from `DrustiSMS` logcat:

- Warning channel registered: PASS
- Notification listener service created: PASS
- Listener connected: PASS
- Google Messages notification callback received: PASS
- Ongoing notification skipped: PASS
- Sensitive-content redaction detected: PASS
- Protected notification safely skipped: PASS

Observed log lines included:

- `Listener connected`
- `Notification received. Source=com.google.android.apps.messaging`
- `Redaction detected=true`
- `Skipped: Android protected sensitive notification content`

Observed device behavior:

- Google Messages SMS notification appeared: PASS
- Separate Drusti AI fraud warning appeared: NOT OBSERVED
- Tapping a Drusti AI warning: NOT TESTED
- Readable notification text available: NO, for the redacted observations
- End-to-end automatic SMS warning: NOT VERIFIED

The listener infrastructure works, but the tested Google Messages notifications did not expose usable message text.

These results must not be described as a successful automatic SMS fraud-warning demonstration.

## 13. Previously Verified Backend Integration

From the November 13 integration evidence:

### SMS Text Analysis

- Endpoint: `POST /api/analyze/text`
- Input: Synthetic KYC/OTP scam
- HTTP: 200
- Risk: High
- Scam type: `credential_theft`
- Six-field response contract: PASS
- Flutter parsing/display: PASS

### Manual URL Analysis

- Endpoint: `POST /api/analyze/url`
- Input: `https://example.com/verify`
- HTTP: 200
- Risk: Medium
- Scam type: `unknown`
- Six-field response contract: PASS
- Flutter parsing/display: PASS

### Protected Verification

- Endpoint: `GET /api/verification`
- HTTP: 200 in previous verified testing

These backend results do not replace physical-device automatic SMS-warning testing.

## 14. Flutter Automated Checks

**Flutter static analysis: PASS**

Observed output:

`No issues found! (ran in 1.2s)`

Evidence:

`docs/pratikshya/nov14_evidence/flutter_analyze.txt`

**Flutter automated tests:** NOT YET CONFIRMED from saved November 14 evidence.

The expected `flutter_test.txt` file was missing when checked.

The specific file `test/day3_analysis_result_test.dart` was also reported absent at the expected path.

A missing specific parser test file is not proof that existing Flutter tests fail.

Run `flutter test` and record its actual result before updating this section.

**Debug APK compilation:** Latest result not yet confirmed in the provided evidence.

**Latest APK signing check:** Fresh log evidence pending; an earlier APK signature check passed.

## 15. Google Play Protect Appeal

**Execution date:** November 18, 2026

- Full-featured APK SHA-256 calculated: PASS
- Full APK contains notification listener: PASS
- VirusTotal submission: COMPLETED
- VirusTotal security vendor detections: 0/67
- Google Play Protect appeal form: SUBMITTED
- Google confirmation displayed: "Your email has been sent"
- Appeal accepted: NOT CONFIRMED
- Full APK installation unblocked: NOT CONFIRMED

The appeal does not guarantee installation approval, nor does approval guarantee readable notification content from every messaging application.

## 16. Remaining Limitations

1. Full-featured APK installation previously blocked by Google Play Protect.
2. Automatic Drusti AI SMS warning not observed in tested Google Messages notifications.
3. Full Odia UI localization incomplete.
4. Feedback category selector not implemented.
5. Feedback draft/send privacy acceptance not fully confirmed.
6. Individual Safety Center external links not fully verified.
7. Invalid URL rejection test not fully confirmed.
8. Direct proof of Email URL detector invocation not separately recorded.
9. Latest Flutter automated test and release-verification logs remain to be finalized.

## 17. Release Decision

**Temporary listener-free APK:** Physical-device installation and tested QR/authentication/navigation flows PASS.

**Full-featured APK:** NO-GO for unrestricted public distribution based on previously observed Play Protect blocking and unverified automatic SMS warning behavior.

**November 14 development reporting:** Completed work can be documented and committed with clearly stated pending release issues.

## 18. Security and Evidence Principles

- No Firebase ID tokens in reports.
- No signing passwords or private keystores committed.
- No raw personal SMS or email contents stored in documentation.
- No claim of universal SMS notification access.
- No claim that a low risk level guarantees safety.
- No fabricated QR scans or SMS alerts.
- No claim of Google Play Protect approval without confirmation.


---


---

# November 16 Frontend Acceptance Testing — Final Results

**Developer:** Pratikshya Muduli  
**Branch:** `app-frontend`  
**Development date:** November 16, 2026  
**Final Android verification:** November 19, 2026  
**Platform:** Android, Drusti AI Flutter application  
**Evidence:** Manual Android testing and application screenshots

## 1. Temporary Domain Matching — A01–A12

| ID | Test | Result |
|---|---|---|
| A01 | Domain matching screen opens | PASS |
| A02 | Consent initially OFF | PASS |
| A03 | No hostname history without consent | PASS |
| A04 | Enabling consent starts with empty history | PASS |
| A05 | Manual URL hostname recorded | PASS |
| A06 | Same hostname from QR matches manual source | PASS |
| A07 | Different QR hostname remains separate | PASS |
| A08 | Clear matching history works | PASS |
| A09 | Opt-out clears matching history | PASS |
| A10 | No hostname recording after opt-out | PASS |
| A11 | Non-web QR content is not recorded | PASS |
| A12 | Six-field analysis response preserved | PASS |

**Summary:**

- Tests executed: 12
- Passed: 12
- Failed: 0
- Pass rate: 100%

These are reported manual acceptance-test results, not automated unit-test counts.

### Observed Matching Evidence

Same-hostname test:

- Hostname: `example.com`
- Observed sources: `manual, qr`
- Result: PASS

Different-hostname test:

- Hostname: `example.org`
- Observed source: `qr`
- `example.com` and `example.org` remained separate.
- Result: PASS

Consent, history-clearing, opt-out and non-web QR tests were also reported as PASS.

## 2. Odia Analysis Result Testing

### Suspicious Synthetic Odia Email

- Input: Synthetic Odia-script message containing a KYC-related URL
- Observed risk: `medium`
- Observed scam type: `unknown`
- Observed signal: `credential_or_urgency_words`
- Reasons displayed: PASS
- Safe actions displayed: PASS
- Limitations displayed: PASS
- Result rendering: PASS

The medium concern was associated with structural URL warning indicators. No high-confidence Odia warning pattern was reported.

### Harmless Synthetic Odia Email

- Input: Synthetic school cultural-programme announcement
- Observed risk: `unable_to_assess`
- Observed scam type: `unknown`
- Unsupported high-risk warning: Not observed
- Conservative explanation displayed: PASS
- Safe actions displayed: PASS
- Limitations displayed: PASS
- Result rendering: PASS

**Conclusion:** Both tested messages produced conservative analysis result screens. The harmless message was not incorrectly marked high-risk.

These synthetic messages require Shakti's approval before being described as Shakti-reviewed fixtures.

## 3. Six-Field Response Contract

The frontend continues to use the required analysis response fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

**A12 result:** PASS, as reported in the Android acceptance testing.

## 4. Feedback Functionality

The updated feedback screen provides:

- Four user-selectable feedback categories
- Optional details field
- Explicit confirmation checkbox
- Email draft preparation
- User-controlled recipient selection and sending
- No automatic attachment of analyzed content

The implementation was reviewed. Independent confirmation of successful email-app opening after the latest RadioGroup update is not included in the supplied test evidence.

## 5. Known Limitations

1. Hostname matching is temporary, consent-based and in-memory.
2. Full URLs and raw messages are not stored in matching history.
3. Persistent cryptographic fingerprint storage is not implemented.
4. Matching hostnames do not prove a common fraud campaign.
5. Full Odia translation and real-world detection accuracy are not established.
6. Automatic SMS fraud-warning functionality remains unverified.
7. The full-featured APK's earlier Play Protect installation restriction remains a separate release issue.

## 6. Final Result

**Domain matching: 12/12 PASS, 0 FAIL.**

**Odia suspicious and harmless example result flows: Observed successfully.**

The tested frontend behavior supports the temporary consent-based matching prototype and conservative Odia analysis display. It does not establish the deferred production features listed above.

---

# November 17, 2026 — Frontend Acceptance Test Results

**Developer:** Pratikshya Muduli  
**Branch:** `app-frontend`  
**Platform:** Flutter Android application  
**Test date:** November 17, 2026

## 1. Acceptance Test Matrix

| Test ID | Test Description | Result |
|---|---|---|
| N17-01 | Five-tab navigation | PASS |
| N17-02 | Firebase sign-out and verified sign-in | PASS |
| N17-03 | Automatic SMS notification warning | BLOCKED / NOT VERIFIED |
| N17-04 | Protected backend verification | PASS |
| N17-05 | Authenticated URL API | PASS |
| N17-06 | Authenticated SMS analysis API | PASS |
| N17-07 | Test description not recorded | PASS |
| N17-08 | Manual URL consent and analysis | PASS |
| N17-09 | Invalid URL rejected safely | PASS |
| N17-10 | QR URL scan and analysis | PASS |
| N17-11 | Non-web QR handled safely | PASS |
| N17-12 | Temporary matching and opt-out regression | PASS |
| N17-13 | Suspicious email with consent | PASS |
| N17-14 | Harmless English email | PASS |
| N17-15 | Odia suspicious and harmless result flow | PASS |
| N17-16 | Feedback category, confirmation and draft | PASS |
| N17-17 | Official verification and reporting links | PASS |
| N17-18 | Offline API failure and recovery | PASS |
| N17-19 | QR cancellation | PASS |
| N17-20 | Sign-out clears temporary matching state | PASS |
| N17-21 | Larger-text accessibility smoke test | PASS |

## 2. Test Summary

| Result | Count |
|---|---:|
| PASS | 20 |
| BLOCKED / NOT VERIFIED | 1 |
| FAIL | 0 |
| Total | 21 |

**Reported passing rate:** 20/20 completed tests.

N17-03 is excluded from the completed-test denominator because it remains blocked / not verified.

## 3. Important Test Notes

### N17-03 — Automatic SMS Notification Warning

**Result: BLOCKED / NOT VERIFIED**

The automatic SMS warning was not established as a successful end-to-end feature. Manual SMS analysis API success does not demonstrate that an incoming Android notification can be read, analyzed and followed by a separate Drusti AI warning.

### N17-07

The test ID was reported as PASS, but its test description was not included in the supplied results. The description should be added when confirmed.

### N17-16 — Feedback

The reported PASS covers feedback category selection, confirmation and draft preparation.

The later changes involving recipient handling, email formatting and up to five image attachments require separate verification. They must not be inferred from this test result.

### N17-18 — Offline API Failure and Recovery

The offline API failure and recovery test was reported as PASS.

A later screenshot showed the session-verification error instead of the intended network-specific message. The proposed error-message correction must be retested before marking that correction as verified.

## 4. Final Acceptance Conclusion

Twenty November 17 frontend acceptance tests were reported as passed. Automatic SMS notification warning remains blocked / not verified.

These results represent the reported acceptance checks and do not establish universal Android notification access, successful automatic SMS warnings or production readiness of the full-featured APK.