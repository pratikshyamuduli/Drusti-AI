# Drusti AI — Day 4 Bilingual and Combined QA Report

**Date:** November 14, 2026
**Developer:** Shakti
**Role:** SMS/Email AI/ML Developer
**GitHub Branch:** `ai-sh`

## 1. Objective

Review the English and Odia warning messages, verify their meaning and clarity, and document the final SMS/email quality assurance activities for the Drusti AI MVP.

The goal is to provide understandable, responsible scam-risk warnings without presenting predictions as proof of fraud.

## 2. Localization Files

**Localization source:** `ai/sms/warning_strings.json`

**Supported interface languages:**
- English (`en`)
- Odia (`or`)

**Localization test:** `ai/sms/test_localization.py`

## 3. Human Translation Review

**Status:** PASS

**Review method:** Manual review by Shakti and teammates.

**Confirmed findings:**
- English and Odia warning messages convey the same meaning.
- Odia translations are understandable and appropriate.
- Warning messages do not claim certainty about fraud.
- No translation corrections were required.

**Conclusion:** The reviewed English/Odia warning text is approved for MVP use.

This is a review of warning-message translations, not an evaluation of Odia scam-classification accuracy.

## 4. Localization Review Checklist

| Review Item | Status |
|---|---|
| English/Odia meaning consistency | PASS |
| Human review by teammates | PASS |
| Understandable Odia warning text | PASS |
| Avoids definitive fraud claims | PASS |
| Translation corrections required | None reported |
| Final app display verification | Pending team confirmation |

## 5. Automated Testing

**SMS module command:**

`python -m pytest ai/sms/ -q`

**November 14 result:** 44 passed.

**Evidence file:** `docs/shakti/evidence/nov14_sms_tests.txt`

**Separate localization test command:**

`python -m pytest ai/sms/test_localization.py -v`

The existing localization test passed in the earlier documented development run. A separate November 14 localization rerun should be recorded if performed.

## 6. SMS/Email Combined QA

**Test data:** `docs/shakti/day4_sms_email_cases.csv`

**Runner:** `ai/sms/day4_combined_qa.py`

**Evidence:** `docs/shakti/evidence/nov14_combined_qa.txt`

**Status:** Pending final result confirmation.

The combined QA review covers suspicious SMS messages, ordinary notifications, email subject analysis, false-positive handling, empty inputs, and Odia-language limitations.

Actual observed results must be recorded from the runner output. Synthetic scenarios must not be presented as real-world accuracy measurements.

## 7. QR Payload Review

**Fixture file:** `docs/shakti/qr_payload_review.csv`

**Review script:** `ai/sms/day4_qr_fixture_review.py`

**Review categories:**
- HTTP/HTTPS URLs
- Ordinary text
- UPI URI payloads
- Malformed URLs
- Non-HTTP URI schemes
QR payload fixture review: PASS
Result: 6/6 synthetic fixtures passed.
Limitation: Fixture classification only; Flutter camera scanning and backend routing were not tested by this script.

## 8. Integration Coordination

**SMS/Email detector:** Shakti
**URL analysis:** Debashree
**Flutter frontend and QR scanning:** Pratikshya
**Backend integration and deployment:** Srusti

The SMS/email detector returns the six required response fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The existing detector maintains this contract.

Live authenticated API and combined text/URL integration results require separate team verification.

## 9. Responsible AI Limitations

- The ML baseline was trained on English SMS spam data.
- Odia interface translation review does not establish Odia scam-classification accuracy.
- The detector may produce false positives and false negatives.
- Low risk does not guarantee safety.
- Synthetic examples do not represent every real-world scam.
- Email analysis uses manually submitted text and subject information.
- QR decoding does not establish whether a destination is trustworthy.
- All outputs are warnings and recommendations, not definitive fraud judgments.
## 10. Verified Combined Email and URL Integration

**Date:** November 14, 2026
**Verification performed by:** Srusti
**Environment:** Local backend and URL modules
**Status:** PASS

### Test Results

| Component | Observed Result |
|---|---|
| Text risk level | `high` |
| Scam category | `bank_impersonation` |
| Triggered signal | `kyc_account_threat` |
| Extracted URL | `https://verify.other.example/login` |
| Independent URL structural risk | `low` |
| URL warning signals | None |
| Backend risk preservation | PASS |
| Six-field response contract | PASS |
| Analysis limitations preserved | PASS |

### Findings

The combined analysis successfully detected a suspicious KYC-related message while extracting and independently analyzing its embedded URL.

Although the URL detector reported low structural risk, the backend correctly preserved the high-risk finding from the message text.

This demonstrates that a low-risk URL result does not override a higher-risk message warning.

### Scope and Limitations

- All four integration checks passed in the current local backend.
- No module changes were required.
- Flutter UI presentation was not tested.
- This result does not establish live deployed API readiness or real-world detection accuracy.

**Conclusion:** Combined email and URL analysis passed the reported local integration verification.