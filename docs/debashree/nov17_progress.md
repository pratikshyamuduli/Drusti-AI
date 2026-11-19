# Drusti AI — Daily Development Report

**Date:** November 17, 2026  
**Name:** Debashree Behera  
**Role:** URL Detection, URL Analysis, Explainable AI (XAI), and Cross-Channel Integration  
**GitHub Branch:** `ai-de`

## 1. Today's Assigned Tasks

1. Review URL detection, hostname matching, lookalike detection, and XAI regression.
2. Continue reviewing security requirements, including HMAC-SHA-256, Android Keystore requirements, consent, opt-out, and Clear History.
3. Prepare the cross-channel test matrix.
4. Coordinate Android manual testing and integration checks.
5. Capture genuine terminal and Android testing evidence.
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
- Saved pytest terminal evidence as `docs/debashree/nov17_pytest_evidence.png`.
- Saved lookalike comparison evidence as `docs/debashree/nov17_lookalike_evidence.png`.
- Saved cross-channel reference test evidence as `docs/debashree/nov17_cross_channel_reference.png`.
- Prepared the November 17 development progress report.
- Completed manual Android testing of the URL analysis flow.
- Completed manual Android testing of the QR scanning and URL analysis flow.
- Checked the QR plain-text result behaviour.
- Completed manual Android testing of the email analysis flow.
- Verified that URL analysis is blocked when the required online-analysis consent is not provided.
- Tested QR camera permission-denied behaviour.
- Tested QR camera permission-allowed behaviour and confirmed that the camera preview opens.
- Saved 18 Android testing evidence files under `docs/debashree/nov17_android_testing/`.

## 3. Tasks Pending / Blocked

The following items still require separate verification or coordination:

- Complete SMS notification-listener integration testing with Pratikshya.
- Verify any remaining Python-level cross-channel test results against actual terminal output.
- Complete the security requirements review against the actual implementation, including HMAC-SHA-256, Android Keystore, opt-out, and Clear History.
- Confirm that the final abstract claims match the implemented functionality.
- Verify the latest GitHub PR #1 status.
- Confirm the final test counts from actual test output.
- Confirm that all new evidence and documentation files are committed and pushed.

**Note:** Android manual testing is no longer pending. SMS notification integration and the remaining security checks are separate tasks and should not be marked complete without evidence.

## 4. Testing and Evidence

| Evidence | File / Location | Status |
|---|---|---|
| Cross-channel test matrix | `docs/debashree/nov17_cross_channel_matrix.md` | Prepared |
| Cross-channel Python test | `tests/test_cross_channel_nov17.py` | Created |
| Cross-channel test record | `docs/debashree/nov17_cross_channel_tests.txt` | Saved |
| Test results record | `docs/debashree/nov17_test_results.txt` | Saved |
| Pytest terminal screenshot | `docs/debashree/nov17_pytest_evidence.png` | Saved |
| Lookalike comparison screenshot | `docs/debashree/nov17_lookalike_evidence.png` | Saved |
| Cross-channel reference screenshot | `docs/debashree/nov17_cross_channel_reference.png` | Saved |
| URL technical evidence | `docs/debashree/nov17_url_technical_evidence.md` | Prepared |
| Abstract URL sign-off | `docs/debashree/nov17_abstract_url_signoff.md` | Prepared |
| Android manual testing evidence | `docs/debashree/nov17_android_testing/` | 18 files saved |

### Android Manual Testing Evidence

| Screenshot numbers | Test area | Evidence |
|---|---|---|
| 01–02 | Manual URL input and analysis result | Saved |
| 03–04 | QR scanner and QR URL analysis | Saved |
| 05 | QR plain-text result | Saved |
| 06–07 | Email input and analysis result | Saved |
| 08 | Home screen | Saved |
| 09–10 | Safety verification directory and fraud reporting/help | Saved |
| 11–12 | Privacy and permissions, About Drusti AI | Saved |
| 13–15 | Account/language settings and backend tests | Saved |
| 16 | Link analysis blocked without consent | Saved |
| 17 | QR camera permission allowed | Saved |
| 18 | QR camera permission denied | Saved |

Screenshots 08–15 are supplementary application and integration evidence. They should not be treated as proof that every associated feature has passed functional testing.

### Actual Test Results

- Python test counts: Refer to `docs/debashree/nov17_test_results.txt` and the saved terminal evidence.
- Passed tests: Must match actual terminal output.
- Failed tests: Must match actual terminal output.
- Skipped tests: Must match actual terminal output.
- Android observations: Documented through the 18 saved screenshots.

No unverified test counts or results are claimed.

## 5. Abstract and Technical Claim Review

The abstract and technical descriptions must distinguish implemented functionality from future roadmap features.

The following technical limitations are important:

- URL analysis evaluates supported URL structures and indicators; it does not establish that a website is safe.
- QR URL analysis reuses the URL analysis approach; it does not guarantee that every QR payload is safe.
- QR plain-text results should not be described as verified payment information.
- SMS and email URL extraction must be described according to the actual implemented input flow.
- Python-level hostname or HMAC reference tests do not establish production Android Keystore integration.
- Cross-channel hostname similarity does not prove a coordinated fraud campaign.
- Lookalike detection claims must match the actual tested implementation.
- Unsupported cases must retain appropriate uncertainty and limitations.

**Abstract review status:** Technical documentation prepared; final fact-check and sign-off remain subject to verification.

## 6. Android Testing and Observations

The Android manual testing evidence has been collected.

The following behaviours were observed:

1. Manual URL input and analysis result screens were captured.
2. QR scanner screen and QR URL analysis result were captured.
3. QR plain-text result was captured.
4. Email input and analysis result screens were captured.
5. When URL-analysis consent was not provided, the application displayed a message asking the user to approve sending the URL for online analysis.
6. When camera permission was denied, the application displayed a camera-unavailable or permission-denied message.
7. After camera permission was allowed, the QR camera preview opened.

**Android manual testing status:** Evidence collected and saved.

**Remaining integration work:** SMS notification-listener integration and any additional consent, opt-out, or Clear History checks require separate verification.

## 7. Security and Privacy Review

The security requirements review covers:

- HMAC-SHA-256 fingerprinting requirements.
- Android Keystore requirements for secure device-specific key handling.
- User consent before optional fingerprinting or storage.
- Opt-out behaviour.
- Clear History behaviour.
- Avoiding unnecessary retention or exposure of raw message content.

**Current status:** Requirements and implementation still need to be checked against the actual integrated code.

The successful or observed consent-blocking behaviour must not be treated as proof that all privacy requirements are implemented.

Python reference testing must not be treated as proof of production Android security integration.

## 8. GitHub Status

**Branch:** `ai-de`

**Previous report record:** Commit SHA `e7bd2bf` was recorded in the earlier report.

**Latest working-tree check:** `git status --short --branch` showed the branch as `ai-de`, tracking `origin/ai-de`, with three untracked items:

- `ai/url/url_detector_day1_backup.py`
- `docs/day-2.md`
- `docs/debashree/nov17_android_testing/`

The Android evidence folder contains 18 files.

**Current commit status:** The newly listed untracked items are not yet included in Git.

**Current push status:** The latest push status has not been independently verified.

Do not report the new Android evidence as committed or pushed until Git confirms it.

## 9. Overall Progress

The cross-channel documentation, URL technical evidence, abstract review material, and Android manual testing evidence have been prepared.

The Android manual testing screenshots are saved, including URL, QR, email, consent, and camera permission observations.

The remaining work concerns verification of outstanding integration and security requirements, final technical sign-off, and GitHub handoff.

**Overall status:** Manual Android testing evidence collected; remaining integration, security verification, and GitHub handoff require follow-up.