# Drusti AI — November 17 Backend Validation Report

**Name:** Srusti Swarupa Mohapatra  
**Role:** Backend Development and API Integration  
**GitHub Branch:** `app-backend`  
**Assigned Task Date:** November 17, 2026  
**Validation Performed:** November 18, 2026

## 1. Objective

Validate Drusti AI's backend integration, API response structure, security protections and deployment readiness. Prepare technical evidence and document verified features and limitations for the hackathon submission.

## 2. Backend Testing Results

| Test | Result |
|---|---|
| Full backend regression | 43 passed |
| Targeted Odia, URL and security tests | 15 passed |
| Request-size and rate-limit tests | 4 passed |
| Six-field API response schema | PASS |
| Full end-to-end Android integration | Not independently verified in this backend test session |

The targeted tests are subsets of the full 43-test suite and are not additional unique test cases.

The six required analysis response fields are:

- `risk_level`
- `scam_type`
- `signals`
- `reasons`
- `safe_actions`
- `limitations`

No failures were observed in the executed local tests.

## 3. Live Backend and Security Validation

**Backend URL:** https://drusti-ai-backend.onrender.com

| Security Check | Observed Result |
|---|---|
| Live `/health` endpoint | Responded with `status: ok` |
| Request without Firebase token | HTTP 401 |
| Request with invalid Firebase token | HTTP 401 |
| Local request-size tests | Passed |
| Local rate-limit tests | Passed |
| Live request with valid Firebase token | Not tested in this session |
| Production rate-limit enforcement | Not independently tested |

Local security tests do not independently establish production enforcement of every security control.

## 4. Render Deployment Verification

The Render dashboard confirmed:

- **Service:** Drusti-AI-Backend
- **Deployment status:** Live
- **GitHub branch:** `app-backend`
- **Deployed commit:** `d6cb077`
- **Deployment trigger:** Auto-Deploy
- **Previous successful deployment:** `d4fac0d`

The deployed commit matches the November 16 backend integration commit.

## 5. Backend Architecture

The application uses the following architecture:

1. Flutter Android application accepts supported user inputs.
2. Firebase authentication protects access to backend analysis endpoints.
3. HTTPS requests reach the FastAPI backend.
4. Backend validation and security controls process incoming requests.
5. Detector integration connects text analysis, Odia rules, URL analysis and supporting warning indicators.
6. The API returns explainable results using the six-field response structure.
7. The Android interface presents risk indicators, explanations and recommended safe actions.

Backend analysis results represent warning indicators rather than proof that a particular message or website is fraudulent.

## 6. Privacy and Technical Limitations

- Testing used synthetic messages and URLs.
- Firebase credentials and private user messages are excluded from this report.
- The current request-size implementation checks actual body size after buffering.
- Python-based cross-channel matching and HMAC fingerprinting reference logic must not be described as verified persistent Android fingerprint storage.
- Real-world fraud-detection accuracy cannot be established solely from regression tests.
- Full production logging and data-retention behavior require separate review.

## 7. Android APK Release Decision

Following the November 18 team-lead update:

**Full-featured signed APK**

- Contains the SMS notification listener.
- Installation on the tested Samsung phone was blocked by Google Play Protect.
- Automatic SMS fraud-warning behavior was not successfully demonstrated end to end.

**Temporary Test APK — `Drusti-AI-Temporary-Test.apk`**

- Does not contain the SMS notification listener.
- Successfully installed on the tested Samsung phone.
- Firebase authentication, navigation, QR scanning, QR analysis and consent handling were successfully tested by the Android team.

**Final presentation decision:** The hackathon demo will use the temporary APK. Automatic SMS notification monitoring and system-level fraud alerts will not be presented as completed working features.

Backend SMS text analysis is separate from automatic Android SMS notification monitoring.

## 8. Evidence and Technical Handoff

Available evidence:

- Local backend regression results.
- Targeted integration and security test results.
- Six-field response schema verification.
- Live backend health and authentication rejection results.
- Render deployment screenshot confirming the deployed branch and commit.
- Backend architecture and privacy explanation.

Remaining coordination:

- Share verified backend evidence with Pratikshya for the PPT and technical documentation.
- Review the final abstract against Shakti's and Debashree's supporting evidence.
- Confirm that final presentation claims match the tested temporary APK.

## 9. Remaining Verification Items

- Valid Firebase ID-token request against the deployed API.
- Production rate-limit behavior.
- Independent HTTP-level multi-channel and unsupported-input regression evidence for this validation session.
- Final abstract technical sign-off.
- Final team coordination and evidence handoff.

## 10. Conclusion

The executed backend regression and targeted security tests passed. The deployed backend was confirmed live on Render at commit `d6cb077`, and unauthenticated or invalid-token requests returned HTTP 401.

The November 17 backend validation work is **partially complete**, with the remaining verification items documented above.

The hackathon demonstration will focus on verified temporary-APK functionality and will not claim operational automatic SMS notification alerts.

## 11. November 17 Technical Review

Debashree's URL/QR abstract contribution was reviewed.

Decision: APPROVED WITH RELEASE CLARIFICATION.

Python URL analysis, lookalike checks, cross-channel
hostname matching and HMAC reference logic are
appropriately distinguished from verified Android
implementation.

The final abstract must exclude any claim that
automatic SMS notification alerts are operational.

Shakti reported 118 passing SMS-module tests,
63 passing combined Odia tests and a matched
model checksum.

Her Odia detector is a conservative rule-based
prototype, not an Odia-trained ML model.

Shakti's final document-level review remains
pending because the November 17 source files
were not accessible for verification.

The final hackathon demo will use the temporary
APK without the SMS notification listener.

## Odia Integration Verification

Date: 19 November 2026

Command: python -m pytest tests/test_odia_integration.py -v

Working directory: backend/

Result: 6 passed in 8.14s

All six Odia integration checks passed:
- Odia OTP SMS detection
- Harmless Odia SMS handling
- Odia email detection
- English OTP detection
- Authentication requirement
- Odia message with embedded URL

Status: Passed

## Verification Directory — Source and Provenance Review

| Official service | Official source | Last checked |
|---|---|---|
| National Cyber Crime Reporting Portal | https://cybercrime.gov.in/ | 13 November 2026 |
| RBI Complaint Management System | https://cms.rbi.org.in/ | 13 November 2026 |

Both entries link directly to their respective official portals. The directory provides independent verification and reporting destinations.

## Privacy and Logging Review

- Backend detector adapter documentation states that raw messages and tokens are not logged.
- Reviewed application code showed no application-level logging of raw message contents.
- Message content is not copied into the detector result.
- Request-size limits and authentication protections are implemented.
- Render/platform-level log retention and production data-retention behaviour have not been independently confirmed.

**Status:** Application-level privacy review completed; infrastructure-level retention confirmation remains outside the verified evidence.
