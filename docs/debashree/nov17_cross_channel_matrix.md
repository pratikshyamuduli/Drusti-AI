# Drusti AI — Cross-Channel Test Matrix

**Date:** November 17, 2026
**Owner:** Debashree Behera
**Role:** URL Detection, Explainable AI (XAI), and Cross-Channel URL Analysis
**Branch:** `ai-de`

## 1. Purpose

This document defines the test cases for checking whether URLs from the supported Drusti AI input channels can be passed to the shared URL-analysis logic and whether matching URL indicators are handled consistently.

The matrix covers:

- Manually pasted URLs
- URLs contained in decoded QR content
- URLs extracted from readable SMS notifications
- URLs extracted from manually pasted email content
- Same-host and different-host comparison
- URL normalization and invalid-input handling
- Consent, opt-out, and Clear History requirements

This document is a test plan and evidence record. A test must not be marked PASS until its expected behavior has actually been verified.

## 2. Current testing limitation

**Step 17 — Android device testing: PENDING / NOT TESTED**

The Android tests have been postponed because Pratikshya is currently unavailable.

Therefore:

- Physical Android QR-camera testing has not been completed.
- Actual Android SMS-notification URL extraction has not been verified.
- Android permission behavior has not been verified.
- End-to-end cross-channel behavior on a physical device has not been confirmed.

These tests will be coordinated with Pratikshya when she is available.

Python-level tests and Android device tests must be reported separately.

## 3. Status definitions

| Status | Meaning |
|---|---|
| PASS | The test was executed and the expected behavior was observed. |
| FAIL | The test was executed and the expected behavior was not observed. |
| NOT TESTED | The test has not yet been executed. |
| BLOCKED | The test cannot currently be completed because a dependency or team member is unavailable. |
| NOT IMPLEMENTED | The required functionality does not currently exist in the implementation. |

## 4. Cross-channel test matrix

| Test ID | Channel / Area | Test scenario | Expected behavior | Actual result | Status |
|---|---|---|---|---|---|
| CC-01 | Manual URL | Submit a valid HTTP/HTTPS URL | The URL is accepted by the URL-analysis logic and available structural indicators are evaluated. | Pending execution | NOT TESTED |
| CC-02 | QR | Analyze a URL obtained from decoded QR content | The decoded URL can be passed to the shared URL-analysis logic. | Android QR-camera verification pending | BLOCKED |
| CC-03 | SMS notification | Analyze a URL extracted from a readable SMS notification | When notification access is granted and a supported notification contains a URL, the URL can be passed to the analysis logic. | Physical Android verification pending | BLOCKED |
| CC-04 | Email | Analyze a URL contained in manually pasted email content | The email URL can be extracted and passed to the URL-analysis logic. | Pending execution | NOT TESTED |
| CC-05 | Cross-channel comparison | Compare the same normalized hostname supplied through two different input sources | The reference comparison should identify a match when the implemented comparison rules consider the hostnames equivalent. | Pending execution | NOT TESTED |
| CC-06 | Cross-channel comparison | Compare two different hostnames | Different hostnames should not be treated as an identical-host match. | Pending execution | NOT TESTED |
| CC-07 | URL normalization | Compare hostnames with differences in letter casing or other supported normalization cases | The implemented normalization rules should produce consistent comparison results. Record the actual normalized values. | Pending execution | NOT TESTED |
| CC-08 | Invalid URL | Submit malformed or incomplete URL input | Invalid input should be handled safely without an unhandled exception. | Pending execution | NOT TESTED |
| CC-09 | URL scheme | Submit a non-HTTP/HTTPS URL | The implementation should follow its documented scheme-handling policy and must not incorrectly treat unsupported schemes as ordinary web URLs. | Pending execution | NOT TESTED |
| CC-10 | Consent | Check behavior when the user has not consented to optional fingerprinting or storage | Optional fingerprinting or storage must not be enabled without the required consent. | Implementation review pending | NOT TESTED |
| CC-11 | Opt-out | Check behavior after the user opts out | Optional collection or fingerprinting should stop according to the approved implementation. | Implementation review pending | NOT TESTED |
| CC-12 | Clear History | Check the Clear History behavior | User-controlled saved history should be cleared according to the implemented policy. | Implementation review pending | NOT TESTED |
| CC-13 | Privacy | Review whether raw message bodies are unnecessarily retained or exposed in logs | Sensitive raw message content should not be unnecessarily retained or exposed. | Implementation review pending | NOT TESTED |
| CC-14 | Fingerprint security | Review the HMAC-SHA-256 reference and its key-handling assumptions | The implementation must not expose secret keys or claim production Android Keystore protection without device-level verification. | Security review pending | NOT TESTED |

## 5. Evidence to collect

For each executed test, record:

1. Test ID.
2. Input type and sanitized test input.
3. Command or application action used.
4. Actual output or observed behavior.
5. PASS, FAIL, NOT TESTED, BLOCKED, or NOT IMPLEMENTED.
6. Relevant test name, log location, or screenshot reference.
7. Any limitation or follow-up action.

Use synthetic test URLs and messages. Do not include real people's private messages, personal information, passwords, OTPs, or secret keys.

## 6. Important implementation boundaries

- The shared URL-analysis logic does not by itself prove that Android QR-camera integration is working.
- Python reference tests do not prove that Android SMS notifications are being read or processed correctly.
- SMS notification monitoring is limited to eligible readable notifications when the user has granted the required permission. It is not complete SMS-inbox monitoring.
- Email analysis in the MVP is based on manually submitted email content, not automatic email-inbox access.
- Matching a hostname across two sources does not prove that the sources belong to a coordinated fraud campaign.
- A Python HMAC reference implementation does not prove secure production key storage on Android.
- Cross-Channel Scam Intelligence and Privacy-Preserving Scam Fingerprinting are roadmap concepts; do not describe the full future capabilities as completed MVP features.

## 7. Pending coordination with Pratikshya

When Pratikshya is available, coordinate the following Android checks:

- Manual QR scan containing a synthetic test URL.
- URL extraction from a supported readable SMS notification.
- Notification-access permission granted and denied.
- Verification that the extracted URLs reach the intended analysis flow.
- Opt-out and Clear History behavior, if these controls are integrated into the Android app.

Update the relevant test rows only after observing the actual device behavior.

## 8. Current conclusion

The cross-channel test matrix has been prepared as a structured QA record.

Step 17 Android device testing remains pending because Pratikshya is unavailable. No Android integration result is claimed in this document.

Python-level URL and reference-comparison tests must be executed and recorded separately. Security requirements concerning consent, opt-out, Clear History, and fingerprint key handling must also be verified against the actual implementation before being marked PASS.

**Prepared by:** Debashree Behera
**Branch:** `ai-de`
**Date:** November 17, 2026