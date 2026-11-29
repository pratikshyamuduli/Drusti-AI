# Drusti AI â€” November 18 SMS/Email and Odia Release Handoff

**Date:** November 18, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`
**Release Stage:** Final QA and Release Freeze

## 1. Purpose

This document records the November 18 final testing, model verification, Odia language review, and release handoff for the SMS/Email and Odia analysis components of Drusti AI.

The objective was to confirm that the existing implementation remained stable before the final hackathon submission and to communicate verified functionality and remaining limitations to the team.

No model retraining, model replacement, or unapproved detection-rule changes were performed.

## 2. November 18 SMS/Email Regression Results

The existing Python regression tests were rerun successfully.

| Test Suite | November 18 Result | Status |
|---|---|---|
| India-specific SMS/Email regression | 11 passed | PASS |
| Text detector regression | 19 passed | PASS |
| Day 3 regression | 17 passed | PASS |
| Localization regression | 1 passed | PASS |
| Complete SMS-module regression | 118 passed | PASS |

**Complete-suite command:**

`python -m pytest ai/sms/ -q`

**Result:** 118 passed, 0 failures.

The complete suite includes the individual regression tests, so their counts must not be added together.

These results verify the covered local Python behavior, not the complete Android application.

## 3. English SMS Model Verification

**Model:** `sms-baseline-v0.1`
**Dataset:** UCI SMS Spam Collection
**Feature extraction:** TF-IDF
**Algorithm:** Logistic Regression
**Artifact:** `ai/sms/sms_model.joblib`

### Previously Documented Evaluation

| Metric | Value |
|---|---:|
| Cleaned examples | 5,157 |
| Training examples | 4,125 |
| Testing examples | 1,032 |
| Held-out English SMS accuracy | 97.97% |
| Spam precision | 90% |
| Spam recall | 94% |
| Spam F1-score | 92% |

These historical results apply to English SMS ham/spam classification only.

They must not be presented as real-world financial fraud-detection or Odia scam-detection accuracy.

### SHA-256 Verification

**Expected and observed checksum:**

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

**Result:** PASS â€” CHECKSUM MATCHED.

The existing local model artifact matched the documented reference.

No retraining or replacement was performed.

## 4. India-Specific Scam-Warning Regression

The existing regression tests cover selected Indian scam scenarios and false-positive protections, including:

1. Suspicious OTP or PIN disclosure requests.
2. Bank-account and KYC-related threats.
3. Electricity-disconnection threats.
4. Ordinary OTP safety advice.
5. Scheduled electricity-maintenance notices.
6. Existing manual SMS/Email analysis behavior.

**November 18 result:** 11 passed.

The supported warning rules remained compatible with the tested implementation.

The detector identifies possible warning indicators rather than proving fraud.

## 5. Odia Detection Review

The Odia detector is implemented in:

`ai/sms/odia_rules.py`

It uses conservative rule-based pattern matching and is not a separately trained Odia machine learning model.

### November 18 Representative Manual Tests

| Case | Expected Category | Observed Risk | Status |
|---|---|---|---|
| H001 | Suspected scam | `high` | PASS |
| H009 | Ordinary | `unable_to_assess` | PASS |
| H017 | Ambiguous | `unable_to_assess` | PASS |

### H001

The detector identified:

`odia_otp_disclosure_request`

It generated a high-risk warning with a corresponding explanation and safety advice.

**Result:** PASS.

### H009

The ordinary message returned `unable_to_assess` with no unsupported high-risk warning.

**Result:** PASS.

### H017

The ambiguous message returned `unable_to_assess`, preserving uncertainty.

**Result:** PASS.

### Meaning of Unable to Assess

`unable_to_assess` means the limited rule set did not identify sufficient supported evidence for a warning.

It does not establish that a message is safe, legitimate, or fraudulent.

## 6. Existing Synthetic Odia Evaluation

The existing evaluation dataset contains 24 synthetic cases:

| Category | Count |
|---|---:|
| Suspected scam | 8 |
| Ordinary | 8 |
| Ambiguous | 8 |
| Total | 24 |

Previously documented evaluation results:

| Metric | Result |
|---|---:|
| True positives | 8 |
| False positives | 0 |
| True negatives â€” ordinary cases without high alerts | 8 |
| False negatives | 0 |
| Unable to assess | 16 |

The ordinary and ambiguous cases returned `unable_to_assess`.

These are synthetic evaluation results and do not establish real-world Odia fraud-detection accuracy.

## 7. Six-Field Response Contract

The existing analysis response contains:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The three manually reviewed Odia outputs contained these six fields.

The separate automated 24-case contract-check result has not yet been supplied for this handoff.

## 8. Bilingual Warning and Fluent-Odia Review

### Files Reviewed

1. `ai/sms/warning_strings.json`
2. `ai/sms/odia_rules.py`

### Review Performed by Shakti

The bilingual warning resource and Odia detection rules were manually reviewed on November 18.

The review covered:

- Odia warning wording.
- Meaning and clarity of translated safety instructions.
- Consistency with the corresponding English messages.
- Odia scam-related words and phrases used in the detection rules.
- Readability and appropriateness of the existing Odia text.

### Review Findings

After inspecting both files, Shakti confirmed that the existing Odia wording was correct and acceptable for the current prototype.

No wording corrections were identified during this review.

No detection-rule changes were required.

### Verification Summary

| Review Item | Status |
|---|---|
| JSON syntax validation | PASS |
| English and Odia sections present | PASS |
| Matching translation keys in supplied JSON | PASS |
| Automated localization regression | PASS â€” 1 test |
| Manual review of Odia warning strings | PASS â€” Shakti |
| Manual review of Odia rule wording | PASS â€” Shakti |
| Odia wording corrections required | None identified |
| Independent linguistic approval | Not separately confirmed |

**Fluent-Odia review status:** Completed by Shakti.

This is a developer-performed language review, not independent linguistic validation.

The review does not establish real-world Odia scam-detection accuracy.

## 9. Android APK and Release Limitations

The full-featured signed APK includes an Android SMS notification listener.

However, Google Play Protect blocked installation on the tested Samsung phone.

During emulator testing, Google Messages redacted SMS notification content, preventing complete end-to-end verification of automatic SMS fraud warnings.

The temporary demonstration APK excludes the SMS notification listener.

The team reported successful Samsung-device testing of Firebase authentication, navigation, QR scanning, QR analysis, and consent handling.

### Final Presentation Restriction

Automatic SMS notification monitoring and system-level fraud alerts must not be presented as verified working features in the final hackathon PPT or demonstration.

Local Python SMS/Email regression results do not independently establish working automatic Android SMS monitoring.

## 10. Team Handoff Responsibilities

### Srusti â€” Backend Integration

Requested confirmation:

- Backend compatibility with the existing SMS/Email analysis interface.
- Six-field response-contract compatibility.
- Technical review of model and Odia prototype claims.
- Remaining integration blockers.

**Status:** Pending confirmation.

### Pratikshya â€” Team Lead and Android Release

Requested confirmation:

- Final APK demonstration scope.
- Exclusion of unverified automatic SMS monitoring.
- Final release and submission approval.

**Status:** Pending confirmation.

### Debashree â€” URL/XAI Integration

Coordination requirements:

- Preserve the shared explainable response contract.
- Maintain conservative risk explanations.
- Avoid presenting reference implementations as verified Android integrations.

**Status:** Pending confirmation.

### Shakti â€” SMS/Email and Odia AI/ML

Completed:

- India-specific SMS/Email regression.
- Text detector regression.
- Day 3 regression.
- Localization regression.
- Complete SMS-module regression.
- English SMS model checksum verification.
- H001, H009, and H017 manual Odia testing.
- Bilingual JSON syntax validation.
- Manual review of Odia warning translations.
- Manual review of Odia detection-rule wording.
- Preparation of final release documentation.

## 11. Release Status

| Item | Status |
|---|---|
| India-specific SMS/Email regression | PASS |
| Complete SMS-module regression | PASS â€” 118 tests |
| Model SHA-256 verification | PASS |
| Three representative Odia cases | PASS |
| Bilingual JSON syntax | PASS |
| Odia warning-string manual review | PASS â€” Shakti |
| Odia rule-wording manual review | PASS â€” Shakti |
| Separate automated 24-case contract result | Awaiting recorded result |
| Separate automated key-parity result | Awaiting recorded result |
| Independent linguistic approval | Not separately confirmed |
| Srusti backend approval | Pending |
| Pratikshya final release approval | Pending |
| Automatic SMS notification monitoring | Not end-to-end verified |

## 12. Supporting Evidence

- `docs/shakti/baseline_report.txt`
- `docs/shakti/final_sms_model_card.md`
- `docs/shakti/nov17_odia_qa.md`
- `docs/shakti/nov17_sms_email_regression.md`
- `docs/shakti/nov18_final_odia_qa.md`
- `docs/shakti/nov18_final_sms_email_regression.md`
- `docs/shakti/nov18_model_release_addendum.md`
- `ai/sms/odia_rules.py`
- `ai/sms/warning_strings.json`

## 13. Final Handoff Summary

The November 18 local SMS/Email regression and model verification work completed successfully.

All 118 tests in the complete SMS-module suite passed, and the English SMS model checksum matched the documented reference.

The three representative Odia cases produced the expected conservative warning behavior.

The bilingual warning JSON syntax check passed.

Shakti also completed a manual review of the Odia warning translations and Odia detection-rule wording, confirming that no wording corrections were required for the current prototype.

No retraining, model replacement, or unapproved detection-rule changes were performed.

Final backend integration and Android release approvals remain separate responsibilities.

**Handoff Status: Local regression, model verification, and Shakti's Odia language review completed. Final team release sign-off pending.**