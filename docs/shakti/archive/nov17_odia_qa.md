# Drusti AI â€” November 17 Odia Release QA

**Date:** November 17, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`

## 1. Objective

The objective of the November 17 Odia release audit was to verify the repeatability of the existing conservative Odia scam-warning rules, review suspicious and ordinary synthetic messages, examine ambiguous and unsupported inputs, and confirm the existing six-field analysis response contract.

The audit was performed without retraining the English machine learning model or introducing a new Odia-trained model.

## 2. Evaluation Scope

The November 17 audit reused the previously evaluated November 16 synthetic Odia holdout dataset and introduced six additional diagnostic probes.

| Evaluation Component | Number of Cases |
|---|---:|
| Previously evaluated synthetic Odia cases | 24 |
| Additional diagnostic probes | 6 |
| Total audit records | 30 |
| New independent holdout evaluation cases | 0 |

The 24 repeated synthetic examples consisted of:

- 8 suspected-scam messages.
- 8 ordinary messages.
- 8 ambiguous messages.

The six diagnostic probes examined empty input, English-only input, mixed-language suspicious and ordinary messages, ambiguous text, and the email analysis pathway.

**Important:** The November 17 audit is a repeatability and diagnostic review, not an independent new fraud-detection evaluation.

## 3. Actual November 17 Evaluation Results

The following results were obtained by executing:

`python -m ai.sms.nov17_odia_release_audit`

### Repeated Synthetic Holdout Confusion Matrix

| Metric | Actual Result |
|---|---:|
| True Positives (TP) | 8 |
| False Positives (FP) | 0 |
| True Negatives (TN â€” ordinary messages without a high alert) | 8 |
| False Negatives (FN) | 0 |
| Total binary-scored cases | 16 |
| Ambiguous cases excluded from binary scoring | 8 |

### Observed Risk Distribution

| Risk Level | Number of Cases |
|---|---:|
| `high` | 8 |
| `unable_to_assess` | 16 |
| Total repeated cases | 24 |

The eight ordinary cases returned `unable_to_assess` rather than a confirmed-safe classification.

Therefore, the binary true-negative count represents the absence of a high-risk alert, not proof that those messages were safe.

The eight ambiguous cases were excluded from binary confusion-matrix scoring.

## 4. Suspicious Synthetic Case Review

All eight labeled suspicious synthetic examples produced high-risk warning indicators.

| Case ID | Detected Warning Signal | Observed Risk |
|---|---|---|
| H001 | `odia_otp_disclosure_request` | high |
| H002 | `odia_account_threat` | high |
| H003 | `odia_threat_payment` | high |
| H004 | `odia_job_advance_fee` | high |
| H005 | `odia_prize_fee` | high |
| H006 | `odia_courier_fee` | high |
| H007 | `odia_digital_arrest_payment`, `odia_threat_payment` | high |
| H008 | `odia_otp_disclosure_request`, `odia_account_threat` | high |

No missed high-risk warning was observed among these eight previously evaluated suspicious synthetic examples.

## 5. Ordinary Synthetic Case Review

Cases H009â€“H016 represented ordinary synthetic messages.

All eight returned:

- Risk level: `unable_to_assess`
- Warning signals: none

No high-risk false-positive warning was observed among these eight examples.

These results demonstrate conservative behavior on the tested examples only.

They do not establish that all legitimate Odia messages will avoid false-positive warnings.

## 6. Ambiguous Synthetic Case Review

Cases H017â€“H024 represented ambiguous synthetic messages.

All eight returned:

- Risk level: `unable_to_assess`
- Warning signals: none

The detector did not force a high-risk classification when its supported warning patterns were absent.

This behavior is consistent with the prototype's conservative assessment design.

## 7. Additional Diagnostic Probe Results

Six diagnostic probes were executed after the repeated synthetic evaluation.

| Probe ID | Scenario | Observed Risk | Detected Signals |
|---|---|---|---|
| P001 | Empty input | `unable_to_assess` | None |
| P002 | English-only safety advice | `unable_to_assess` | None |
| P003 | Mixed Odia/English suspicious message | `high` | `odia_otp_disclosure_request` |
| P004 | Mixed Odia/English ordinary message | `unable_to_assess` | None |
| P005 | Ambiguous Odia message | `unable_to_assess` | None |
| P006 | Odia message through email pathway | `high` | `odia_otp_disclosure_request` |

### Diagnostic Observations

1. Empty input did not trigger an invented warning.
2. English-only input was not incorrectly assessed using Odia warning rules.
3. The mixed-language suspicious example retained the expected OTP disclosure warning.
4. The mixed-language ordinary example did not trigger a high-risk alert.
5. The ambiguous example remained uncertain.
6. The previously evaluated suspicious Odia message also triggered an OTP warning when submitted through the email source parameter.

These diagnostic probes were not included in the binary confusion-matrix totals.

The email probe confirms Python-function compatibility with `source="email"`; it does not independently verify the Android email interface or backend integration.

## 8. Automated Regression Test Results

### November 17 Release-Audit Tests

Command executed:

`python -m pytest ai/sms/test_nov17_odia_release_audit.py -q`

**Actual terminal result:**

`29 passed in 0.12s`

### Combined Odia Regression Tests

Command executed:

`python -m pytest ai/sms/test_odia_rules.py ai/sms/test_odia_rules_nov16.py ai/sms/test_nov17_odia_release_audit.py -q`

**Actual terminal result:**

`63 passed in 0.14s`

### Test Summary

| Test Category | Actual Result |
|---|---|
| November 17 release-audit tests | 29 passed |
| Combined Odia regression tests | 63 passed |
| Failures in these runs | 0 |

The 63 combined tests include the 29 November 17 tests and the previously existing Odia tests. These are not separate additional totals.

## 9. Six-Field Response Contract

The November 17 release-audit tests checked the existing six-field response structure:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The contract tests passed for all 24 repeated synthetic evaluation cases.

Additional automated tests verified empty-input handling, English-only input handling, invalid source rejection, oversized input rejection, and non-string input rejection.

No response-contract test failures were observed.

## 10. Bugs, False Positives and Missed Warnings

### Observed Results

- False positives in the repeated binary-scored synthetic cases: 0.
- False negatives in the repeated binary-scored synthetic cases: 0.
- Unexpected high-risk warnings among the ordinary cases: 0.
- Automated test failures: 0.
- Script execution failures: 0.

No unexpected warning behavior was identified in the displayed November 17 audit results.

These findings apply only to the tested examples and cannot establish general real-world reliability.

## 11. Technical and Evaluation Limitations

1. The Odia detector is a conservative rule-based prototype, not an Odia-trained machine learning model.
2. The English SMS model was trained using English spam data, not Odia fraud examples.
3. The November 17 audit reused the November 16 synthetic evaluation cases.
4. The six diagnostic probes are not an independent labeled evaluation dataset.
5. All evaluated examples are synthetic or derived from synthetic examples.
6. The evaluation dataset is small and does not represent the full diversity of Odia-language communication.
7. Dialect variation, spelling differences, paraphrasing and mixed-language messages may affect rule coverage.
8. Zero observed false positives or false negatives in these examples does not establish zero real-world error rates.
9. An `unable_to_assess` result does not mean a message is safe.
10. The detector provides warning indicators, not proof of fraud.
11. Fluent-Odia linguistic validation is not established by these automated tests.
12. Android and backend integration require separate end-to-end verification.

## 12. Integration and Review Status

**Odia Python prototype:** November 17 audit and regression tests passed.

**English SMS model retraining:** Not performed.

**New Odia ML model training:** Not performed.

**Fluent-Odia linguistic review:** Pending separate confirmation.

**Srusti's backend integration approval:** Pending separate confirmation.

**Android end-to-end Odia testing:** Not established by this audit.

## 13. Evidence Files

The following files contain the November 17 Odia audit implementation and evidence:

- `ai/sms/nov17_odia_release_audit.py`
- `ai/sms/test_nov17_odia_release_audit.py`
- `docs/shakti/nov17_odia_audit_results.csv`
- `docs/shakti/nov17_odia_qa.md`

The repeated synthetic evaluation input is:

- `docs/shakti/nov16_odia_holdout_cases.csv`

## 14. Conclusion

The November 17 Odia release audit completed successfully.

The repeated 24-case synthetic evaluation produced 8 true positives, 0 false positives, 8 binary no-high-alert true negatives, 0 false negatives, and 16 unable-to-assess outputs.

Six additional diagnostic probes were executed, and the automated tests completed with 29 passed in the November 17 release-audit file and 63 passed in the combined Odia regression suite.

The results support repeatability, conservative warning behavior and response-contract consistency within the tested examples.

They do not establish real-world Odia fraud-detection accuracy or production-ready Android integration.

**Final Status: November 17 Odia Python audit and regression testing completed successfully. Further linguistic review and backend integration approval remain pending.**