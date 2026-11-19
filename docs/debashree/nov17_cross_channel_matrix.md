# Drusti AI — Cross-Channel Test Matrix

**Date:** November 17, 2026
**Owner:** Debashree Behera
**Role:** URL Detection, Explainable AI (XAI), and Cross-Channel URL Analysis
**Branch:** `ai-de`

## 1. Purpose

This document records the test cases for checking whether URLs from supported Drusti AI input channels can be passed to the shared URL-analysis logic and whether matching URL indicators are handled consistently.

The matrix covers:

- Manually pasted URLs.
- URLs contained in decoded QR content.
- URLs extracted from readable SMS notifications.
- URLs extracted from manually pasted email content.
- Same-host and different-host comparison.
- URL normalization and invalid-input handling.
- Consent, opt-out, and Clear History requirements.

This document distinguishes between Python-level testing, Android manual testing, and implementation-level security verification.

A test must not be marked PASS unless its expected behaviour has actually been verified.

## 2. Current Testing Status

**Android manual testing: COMPLETED WITH SAVED EVIDENCE**

The following Android application flows were manually tested:

- Manual URL input and analysis.
- QR scanning and URL analysis.
- QR plain-text result handling.
- Manual email input and analysis.
- URL-analysis consent denial.
- QR camera permission denied.
- QR camera permission allowed.

A total of 18 Android testing evidence files have been saved under:

`docs/debashree/nov17_android_testing/`

**Remaining limitation:**

- Actual Android SMS-notification URL extraction has not been confirmed by the available testing evidence.
- Production Android Keystore integration has not been established.
- Opt-out and Clear History implementation still require separate verification.
- Python test output confirms 232 passed tests, but the terminal output alone does not identify the individual test cases.

Python-level tests and Android device tests must be reported separately.

## 3. Status Definitions

| Status | Meaning |
|---|---|
| PASS | The test was executed and the expected behaviour was observed. |
| FAIL | The test was executed and the expected behaviour was not observed. |
| NOT TESTED | The test has not yet been executed or verified. |
| BLOCKED | The test cannot currently be completed because a dependency is unavailable. |
| NOT IMPLEMENTED | The required functionality does not currently exist in the implementation. |

## 4. Cross-Channel Test Matrix

| Test ID | Channel / Area | Test scenario | Actual result / evidence | Status |
|---|---|---|---|---|
| CC-01 | Manual URL | Submit a valid HTTP/HTTPS URL | Manual URL input and analysis result screens captured. | PASS |
| CC-02 | QR | Scan QR containing a URL and analyse the decoded destination | QR scanner and URL analysis result captured on Android. | PASS |
| CC-03 | SMS notification | Analyse a URL extracted from a readable SMS notification | No confirmed Android SMS-notification extraction evidence recorded. | NOT TESTED |
| CC-04 | Email | Analyse a URL contained in manually pasted email content | Email input and analysis result screens captured. | PASS |
| CC-05 | Cross-channel comparison | Compare the same normalized hostname supplied through two input sources | Cross-channel reference test documentation and evidence saved. Individual test output must be checked before assigning a separate PASS. | EVIDENCE SAVED |
| CC-06 | Cross-channel comparison | Compare two different hostnames | Requires confirmation from the corresponding actual reference-test output. | NOT VERIFIED |
| CC-07 | URL normalization | Compare hostnames with differences in casing or supported normalization cases | Requires confirmation from actual normalization test output. | NOT VERIFIED |
| CC-08 | Invalid URL | Submit malformed or incomplete URL input | Requires confirmation from the corresponding actual test output. | NOT VERIFIED |
| CC-09 | URL scheme | Submit a non-HTTP/HTTPS URL | Requires confirmation from the corresponding actual test output. | NOT VERIFIED |
| CC-10 | Consent | Attempt online URL analysis without providing the required consent | Application displayed a message requesting approval before online analysis. Screenshot 16 saved. This verifies the observed online-analysis consent gate, not optional fingerprinting consent. | PASS |
| CC-11 | Opt-out | Check behaviour after the user opts out | Separate implementation verification remains necessary. | NOT TESTED |
| CC-12 | Clear History | Check Clear History behaviour | Separate implementation verification remains necessary. | NOT TESTED |
| CC-13 | Privacy | Review whether raw message bodies are unnecessarily retained or exposed in logs | Requires implementation and logging review. | NOT TESTED |
| CC-14 | Fingerprint security | Review HMAC-SHA-256 reference and key-handling assumptions | Production Android Keystore integration has not been established by the available evidence. | NOT TESTED |
| CC-15 | QR permission | Attempt QR scanning after denying camera permission | Application displayed a camera-unavailable or permission-denied message. Screenshot 18 saved. | PASS |
| CC-16 | QR permission | Allow camera permission and open the QR scanner | QR camera preview opened after permission was allowed. Screenshot 17 saved. | PASS |
| CC-17 | QR plain text | Scan QR content that is not a URL | Plain-text result screen captured. Screenshot 05 saved. | PASS |

**Note:** PASS for an observed application flow does not establish that every underlying integration or security requirement has been validated.

## 5. Python Test Execution Evidence

The recorded pytest execution produced the following actual terminal output:

```text
........................................................................ [ 31%]
........................................................................ [ 62%]
........................................................................ [ 93%]
................                                                         [100%]

232 passed in 0.40s
```

Summary:

- Passed: 232
- Failed: 0 reported
- Execution time: 0.40 seconds
- Skipped: Not reported

The available terminal output does not identify individual test modules or map the 232 tests to CC-01 through CC-17.

Therefore, individual Python test cases must be verified using their actual test records before assigning additional PASS statuses.

Evidence:

`docs/debashree/nov17_pytest_evidence.png`

Test record:

`docs/debashree/nov17_test_results.txt`

## 6. Android Testing Evidence

Android manual testing evidence is saved in:

`docs/debashree/nov17_android_testing/`

| Screenshot numbers | Test area |
|---|---|
| 01–02 | Manual URL analysis |
| 03–04 | QR scanning and URL analysis |
| 05 | QR plain-text result |
| 06–07 | Email analysis |
| 08–15 | Supplementary application navigation, safety, privacy, settings and language evidence |
| 16 | Online URL-analysis consent denial |
| 17 | QR camera permission allowed |
| 18 | QR camera permission denied |

The supplementary screenshots should not be treated as proof that every associated feature has passed functional testing.

## 7. Evidence Collection Requirements

For each additional executed test, record:

1. Test ID.
2. Input type and sanitized test input.
3. Command or application action used.
4. Actual output or observed behaviour.
5. PASS, FAIL, NOT TESTED, BLOCKED, or NOT IMPLEMENTED.
6. Relevant test name, log location, or screenshot reference.
7. Any limitation or follow-up action.

Use synthetic test URLs and messages. Do not include real people's private messages, personal information, passwords, OTPs, or secret keys.

## 8. Important Implementation Boundaries

- Shared URL-analysis logic does not by itself prove that Android QR-camera integration is working.
- Python reference tests do not prove that Android SMS notifications are being read or processed correctly.
- SMS notification monitoring is limited to eligible readable notifications when the user has granted the required permission. It is not complete SMS-inbox monitoring.
- Email analysis in the MVP is based on manually submitted email content, not automatic email-inbox access.
- Matching a hostname across two sources does not prove that the sources belong to a coordinated fraud campaign.
- A Python HMAC reference implementation does not prove secure production key storage on Android.
- Online-analysis consent and optional fingerprinting/storage consent are separate requirements.
- Cross-Channel Scam Intelligence and Privacy-Preserving Scam Fingerprinting are roadmap concepts; do not describe the full future capabilities as completed MVP features.

## 9. Remaining Coordination and Verification

The following work requires additional verification:

- Coordinate SMS notification-listener integration checks with Pratikshya.
- Verify URL extraction from supported readable SMS notifications.
- Confirm that extracted URLs reach the intended analysis flow.
- Verify opt-out behaviour.
- Verify Clear History behaviour.
- Review raw message retention and logging.
- Review HMAC-SHA-256 implementation and Android Keystore requirements.
- Verify individual Python reference-test results before assigning additional test IDs as PASS.

## 10. Current Conclusion

The cross-channel test matrix has been updated with the available Android manual testing observations and Python test execution evidence.

Manual URL, QR, and email application flows have been tested and documented. QR plain-text handling, online URL-analysis consent denial, and camera permission granted/denied behaviour have also been documented.

The recorded pytest execution completed with 232 passed tests