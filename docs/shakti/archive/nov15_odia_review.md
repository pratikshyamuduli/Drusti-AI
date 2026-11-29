# Drusti AI â€” November 15 Odia Synthetic Dataset Review

**Date:** November 15, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis Owner
**GitHub Branch:** `ai-sh`
**Status:** Dataset structure verified; language review pending

## 1. Objective

Prepare a small, structured synthetic Odia-language dataset to support the development and testing of conservative, explainable Odia scam-risk detection rules for the revised Drusti AI MVP.

The dataset includes suspicious, ordinary, and ambiguous messages to help identify scam indicators while reducing unnecessary warnings.

## 2. Dataset Details

**File:** `docs/shakti/nov15_odia_synthetic_cases.csv`

**Source:** S4 â€” Team-created synthetic messages.

All examples are fictional and intended for development and testing. No real personal SMS, account credentials, or private financial information is included.

## 3. Dataset Verification Results

| Verification | Result |
|---|---|
| Total synthetic messages | 24 |
| Suspected scam examples | 8 |
| Ordinary examples | 8 |
| Ambiguous examples | 8 |
| CSV headers | Correct |
| Unique message IDs | True |
| Missing fields | 0 |
| Message IDs | O001â€“O024 |
| CSV structure | Verified |

The dataset contains the following fields:

`id`, `channel`, `language`, `text`, `label`, `theme`, `source_id`, `template_group`, `review_status`.

## 4. Scam Categories Covered

The synthetic dataset includes examples representing:

- OTP disclosure requests.
- Fake KYC and bank-account restriction threats.
- Electricity disconnection and payment demands.
- Job registration or advance-fee scams.
- Prize and reward payment scams.
- Courier and parcel payment demands.
- Digital arrest claims.
- Combined account restriction and OTP requests.

Ordinary messages include OTP safety advice, electricity maintenance notices, educational announcements, application confirmations, and parcel delivery notifications.

Ambiguous messages include general payment information, KYC reminders, deadlines, account-related communications, and requests for responses.

## 5. Template Separation and Data Provenance

Each example has a unique identifier and `template_group`.

These groups will help prevent closely related message templates from appearing in both development and held-out evaluation sets.

The dataset is synthetic and does not represent the real-world distribution of Odia-language fraud.

No independent held-out evaluation has been performed at this stage.

## 6. Odia Language Review

**Current status:** Pending fluent-Odia language review.

The following checks are required:

- Verify Odia spelling and grammar.
- Confirm that each message is understandable to ordinary users.
- Check that each label matches the intended message meaning.
- Identify unnatural or misleading translations.
- Confirm that ordinary safety advice is not incorrectly interpreted as a scam.
- Review Odia-English mixed terminology such as OTP, PIN, and KYC.

Individual examples must remain marked `pending` until reviewed and approved.

## 7. Important Risks and Limitations

1. Mentioning OTP, KYC, or payment does not automatically indicate fraud.
2. Legitimate electricity-maintenance notices should not trigger payment-scam warnings.
3. Ambiguous messages may not contain enough evidence for reliable classification.
4. Odia spelling variations and mixed-language messages may reduce rule coverage.
5. Synthetic development examples cannot establish real-world detection accuracy.
6. The existing English SMS spam model has not been validated on Odia-language messages.
7. The system must not describe an unflagged message as guaranteed safe.

## 8. Planned Technical Integration

The synthetic examples will support the development of a separate conservative Odia-rule prototype.

The existing English SMS model, scoring thresholds, and six-field API response contract must remain unchanged unless Srusti approves modifications.

The Odia prototype must undergo unit testing, regression testing, and technical review before backend integration.

## 9. November 15 Progress

**Completed:**

- Created the 24-case synthetic Odia dataset.
- Verified the CSV header structure.
- Confirmed all 24 message IDs are unique.
- Confirmed the 8/8/8 label distribution.
- Verified that no required CSV fields are missing.
- Organized messages by scenario and template group.

**Pending:**

- Fluent-Odia language review and approval.
- Conservative Odia-rule implementation and testing.
- Review of false-positive and ambiguous scenarios.
- Technical approval from Srusti before backend integration.

## 10. Next Steps

1. Complete the Odia language review.
2. Implement `ai/sms/odia_rules.py`.
3. Create `ai/sms/test_odia_rules.py`.
4. Run and document the Odia-rule unit tests.
5. Verify existing English SMS/email regression tests.
6. Share findings and limitations with Srusti.

## Conclusion

The November 15 synthetic Odia dataset has passed structural verification with **24 messages, 24 unique IDs, and zero missing fields**.

The dataset is ready for language review and preliminary rule-development testing. It is not yet linguistically approved or independently validated.

**Final status:** Dataset preparation and structural verification completed; linguistic review and technical validation pending.
## 11. November 15 â€” Odia Rule Prototype Evaluation

**Evaluation type:** Synthetic development-set inspection
**Total cases:** 24
**Prototype:** `ai/sms/odia_rules.py`

### Observed Results

| Category | Total | High | Unable to Assess |
|---|---:|---:|---:|
| Suspected scam | 8 | 8 | 0 |
| Ordinary | 8 | 0 | 8 |
| Ambiguous | 8 | 0 | 8 |
| **Total** | **24** | **8** | **16** |

### Triggered Scam Indicators

- O001: `odia_otp_disclosure_request`
- O002: `odia_account_threat`
- O003: `odia_threat_payment`
- O004: `odia_job_advance_fee`
- O005: `odia_prize_fee`
- O006: `odia_courier_fee`
- O007: `odia_threat_payment`
- O008: `odia_otp_disclosure_request`, `odia_account_threat`

### Observations

1. All eight intended suspicious examples triggered high-risk warnings.
2. None of the eight ordinary examples triggered high-risk warnings.
3. All eight ambiguous examples returned `unable_to_assess`.
4. The OTP safety-advice example O010 did not trigger the OTP disclosure rule.
5. The electricity-maintenance example O011 did not trigger the electricity-payment rule.
6. The digital-arrest example O007 was identified through a general threat-and-payment indicator, not a dedicated digital-arrest indicator.
7. The prototype completed all 24 cases without runtime errors.

### Limitations

- All cases were used during development and are not an independent test set.
- No real-world Odia fraud-detection accuracy has been established.
- Ordinary messages returning `unable_to_assess` must not be described as confirmed legitimate.
- Linguistic review and independent evaluation remain necessary.
- Dedicated digital-arrest detection and mixed-language handling require further review.

### Conclusion

The conservative Odia-rule prototype produced the intended risk-warning behavior on all 24 synthetic development examples.

The results support further testing and technical review, but do not establish production readiness or real-world classification accuracy.

**Status:** Development-set inspection completed; independent validation and backend integration pending.