# Drusti AI — Daily Development Report

**Date:** November 17, 2026  
**Name:** Debashree Behera  
**Role:** URL Detection, URL Analysis, Explainable AI (XAI), and Cross-Channel Integration  
**GitHub Branch:** `ai-de`

## 1. Today's Assigned Tasks

1. Review URL detection, hostname matching, lookalike detection, and XAI regression.
2. Continue the security requirements review, including HMAC-SHA-256, Android Keystore requirements, consent, opt-out, and Clear History.
3. Prepare the cross-channel test matrix.
4. Coordinate actual Android testing with Pratikshya.
5. Capture genuine terminal evidence for successful tests.
6. Fact-check URL, QR, and cross-channel technical claims in the project abstract.
7. Prepare technical documentation and complete the GitHub handoff.

## 2. Tasks Completed

- Prepared the cross-channel test matrix.
- Created `docs/debashree/nov17_cross_channel_matrix.md`.
- Created `tests/test_cross_channel_nov17.py` for cross-channel reference testing.
- Saved the cross-channel test record as `docs/debashree/nov17_cross_channel_tests.txt`.
- Saved the test results record as `docs/debashree/nov17_test_results.txt`.
- Prepared URL technical evidence documentation at `docs/debashree/nov17_url_technical_evidence.md`.
- Prepared the abstract URL sign-off document at `docs/debashree/nov17_abstract_url_signoff.md`.
- Captured and saved pytest terminal evidence as `docs/debashree/nov17_pytest_evidence.png`.
- Captured and saved lookalike comparison evidence as `docs/debashree/nov17_lookalike_evidence.png`.
- Captured and saved cross-channel reference test evidence as `docs/debashree/nov17_cross_channel_reference.png`.
- Prepared the November 17 development progress report.

## 3. Tasks Pending / Blocked

- **Step 17 — Android device testing:** Pending coordination with Pratikshya, who was unavailable.
- Complete the Android QR and SMS notification integration checks with Pratikshya.
- Verify any remaining Python-level cross-channel test results.
- Complete the security requirements review, including consent, opt-out, Clear History, HMAC-SHA-256, and Android Keystore requirements.
- Complete the final abstract fact-check and technical sign-off.
- Verify the latest status of PR #1 on GitHub.
- Update any remaining test counts and evidence references using actual results.

## 4. Testing and Evidence

| Evidence | File / Location | Status |
|---|---|---|
| Cross-channel test matrix | `docs/debashree/nov17_cross_channel_matrix.md` | Prepared |
| Cross-channel Python test | `tests/test_cross_channel_nov17.py` | Created |
| Cross-channel test record | `docs/debashree/nov17_cross_channel_tests.txt` | Saved |
| Test results record | `docs/debashree/nov17_test_results.txt` | Saved |
| Pytest terminal screenshot | `docs/debashree/nov17_pytest_evidence.png` | Captured and saved |
| Lookalike comparison screenshot | `docs/debashree/nov17_lookalike_evidence.png` | Captured and saved |
| Cross-channel reference screenshot | `docs/debashree/nov17_cross_channel_reference.png` | Captured and saved |
| URL technical evidence | `docs/debashree/nov17_url_technical_evidence.md` | Prepared |
| Abstract URL sign-off | `docs/debashree/nov17_abstract_url_signoff.md` | Prepared |

### Actual Test Results

- Test commands: Refer to the saved test results record and actual terminal output.
- Passed tests: To be confirmed from the actual test results.
- Failed tests: To be confirmed from the actual test results.
- Skipped tests: To be confirmed from the actual test results.
- Test log: `docs/debashree/nov17_test_results.txt`

No unverified test counts or results are claimed.

## 5. Abstract and Technical Claim Review

The abstract and technical descriptions must distinguish implemented functionality from future roadmap features.

The following points require verification:

- URL analysis evaluates supported URL structure and indicators; it does not establish that a website is safe.
- QR URL analysis must not be described as physically tested on Android until device testing is completed.
- SMS and email URL extraction must be described according to the actual implemented input flow.
- Python-level hostname or HMAC reference tests do not establish production Android Keystore integration.
- Cross-channel hostname similarity does not prove a coordinated fraud campaign.
- Lookalike detection claims must match the actual tested implementation.
- Unsupported cases must retain appropriate uncertainty and limitations.

**Abstract review status:** Documentation prepared; final technical verification pending.

## 6. Android Testing Coordination

Android device testing remains dependent on Pratikshya's availability.

Planned checks:

1. Manual QR scanning with synthetic test URLs.
2. URL extraction from supported readable SMS notifications.
3. Permission-granted and permission-denied behavior.
4. Verification that extracted URLs reach the intended analysis flow.
5. Consent, opt-out, and Clear History behavior where integrated.

**Current status:** Step 17 remains pending. No physical Android test results are claimed.

## 7. Security and Privacy Review

The security requirements review covers:

- HMAC-SHA-256 fingerprinting requirements.
- Android Keystore requirements for secure device-specific key handling.
- User consent before optional fingerprinting or storage.
- Opt-out behavior.
- Clear History behavior.
- Avoiding unnecessary retention or exposure of raw message content.

**Current status:** Requirements review to be finalized against the actual implementation. Python reference testing must not be treated as proof of production Android security integration.

## 8. GitHub Status

**Branch:** `ai-de`

**Commit status:** Successfully committed.

**Commit message:**

`Nov 17: Validate URL XAI regression, cross-channel matching and evidence`

**Commit SHA:** `e7bd2bf`

**Push status:** Successfully pushed to `origin