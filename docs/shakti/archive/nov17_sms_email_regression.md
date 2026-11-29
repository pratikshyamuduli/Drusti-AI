# Drusti AI â€” November 17 SMS/Email Regression Evidence

**Date:** November 17, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`
**Model Version:** `sms-baseline-v0.1`

## 1. Objective

The objective of the November 17 SMS/Email regression review was to verify the existing English SMS spam-classification baseline, confirm that previously implemented Indian scam-warning rules continue functioning, review selected false-positive protections, and preserve the six-field analysis response contract.

The review also verified the saved model artifact using SHA-256.

No new model training, retraining, or threshold modifications were performed.

## 2. Automated Regression Test Results

The following tests were executed in the existing Python virtual environment.

| Test File / Category | Actual Result | Status |
|---|---|---|
| `test_nov16_indian_regression.py` | 11 passed | PASS |
| `test_text_detector.py` | 19 passed | PASS |
| `test_day3_regression.py` | 17 passed | PASS |
| `test_localization.py` | 1 passed | PASS |
| `test_nov17_odia_release_audit.py` | 29 passed | PASS |
| Combined Odia regression tests | 63 passed | PASS |
| Complete `ai/sms/` test suite | **118 passed** | **PASS** |

The complete SMS-module test suite includes the individual regression and Odia tests listed above. These counts must not be added together as independent totals.

### Complete SMS Module Test Command

`python -m pytest ai/sms/ -q`

**Actual terminal output:**

`118 passed in 2.25s`

**Total failures:** 0

## 3. English SMS/Email Regression Scenarios

The regression tests cover selected warning and ordinary-message scenarios.

### 3.1 OTP Disclosure Requests

The tests verify that messages requesting disclosure of an OTP can trigger the expected warning signal.

The detector uses the `otp_request` signal for supported suspicious requests.

### 3.2 Ordinary OTP Safety Advice

The tests check that selected legitimate instructions such as warnings not to share an OTP do not incorrectly trigger the `otp_request` warning.

This is a narrow false-positive protection and does not guarantee correct classification of all legitimate OTP-related messages.

### 3.3 Electricity Disconnection Threats

The tests verify detection of selected electricity-disconnection messages containing urgent payment or disconnection language.

The corresponding warning signal is `electricity_disconnection_threat`.

### 3.4 Scheduled Electricity Maintenance

The tests verify that selected scheduled maintenance notices do not incorrectly trigger the electricity-disconnection threat signal.

This helps distinguish routine service announcements from supported threat patterns.

### 3.5 Bank Account and KYC Threats

The regression tests verify selected account-blocking and KYC-related warning scenarios.

The detector uses the `kyc_account_threat` signal when supported conditions are satisfied.

### 3.6 Email Analysis

The tests verify the manually supplied email text pathway, including ordinary email content and suspicious KYC-related email messages.

The existing function accepts an email body and optional subject.

These tests do not establish automatic Gmail or Outlook inbox access.

### 3.7 Explainable Warning Outputs

The regression tests verify that supported warnings include the expected response fields, human-readable reasons, safe actions and limitations.

## 4. Model Version and Artifact Verification

**Model Version:** `sms-baseline-v0.1`

**Model File:** `ai/sms/sms_model.joblib`

**Verification Command:**

`Get-FileHash ai/sms/sms_model.joblib -Algorithm SHA256`

### Actual November 17 SHA-256

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

### Previously Documented SHA-256

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

**Verification Result: MATCH**

The local saved model artifact matches the previously recorded reference checksum.

This supports the conclusion that the local model artifact has not changed relative to the documented reference.

No model retraining was performed during this November 17 regression review.

## 5. English Baseline Model Information

The existing English SMS classification baseline uses:

- Dataset: UCI SMS Spam Collection.
- Feature extraction: TF-IDF.
- Classification algorithm: Logistic Regression.
- Classification task: English SMS ham-versus-spam classification.
- Model version: `sms-baseline-v0.1`.

### Previously Recorded Evaluation Results

| Metric | Result |
|---|---:|
| Cleaned dataset examples | 5,157 |
| Training examples | 4,125 |
| Testing examples | 1,032 |
| Held-out English spam accuracy | 97.97% |
| Spam precision | 90% |
| Spam recall | 94% |
| Spam F1-score | 92% |

### Previously Recorded Confusion Matrix

| Actual / Predicted | Ham | Spam |
|---|---:|---:|
| Ham | 891 | 13 |
| Spam | 8 | 120 |

These baseline results were previously recorded in:

- `docs/shakti/baseline_report.txt`
- `docs/shakti/final_sms_model_card.md`

The November 17 regression did not retrain or independently reevaluate the model on a new held-out English dataset.

## 6. Six-Field Analysis Response Contract

The SMS/Email detection module preserves the six-field response contract:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The November 17 regression suite completed successfully without detected contract-test failures.

The response communicates warning indicators and uncertainty rather than definitive proof of fraud.

## 7. Odia Regression Compatibility

The November 17 SMS-module test suite also includes the separate Odia rule-based prototype.

### Actual Odia Results

**November 17 release-audit tests:**

`29 passed in 0.12s`

**Combined Odia tests:**

`63 passed in 0.14s`

The repeated synthetic Odia audit produced:

| Metric | Result |
|---|---:|
| True positives | 8 |
| False positives | 0 |
| Binary true negatives â€” no high alert | 8 |
| False negatives | 0 |
| Unable to assess | 16 |

These are repeatability results on previously evaluated synthetic cases, not new independent fraud-detection validation.

The Odia prototype is rule-based and does not use a separately trained Odia machine learning model.

## 8. Bugs and Regression Findings

### Actual Observations

- Indian SMS/Email regression failures: 0.
- Text detector test failures: 0.
- Day 3 regression failures: 0.
- Localization test failures: 0.
- Combined Odia regression failures: 0.
- Complete SMS-module test failures: 0.
- Saved model hash mismatch: None.

No automated regression failures were observed in the completed November 17 test runs.

This does not establish that the system is free from bugs or that all real-world inputs will be classified correctly.

## 9. Limitations

1. The English baseline was trained on an English SMS spam dataset.
2. The English spam-classification accuracy is not a verified fraud-detection accuracy.
3. The model has not been trained or independently validated for Odia-language fraud detection.
4. The Odia prototype uses conservative rules and synthetic test examples.
5. The Indian scam regression tests cover selected scenarios rather than all possible scams.
6. A low-risk or unflagged message is not guaranteed to be safe.
7. Rule-based detectors may miss unfamiliar wording or generate false-positive warnings.
8. Automatic private email inbox scanning is not supported by these tests.
9. The local regression results do not independently establish authenticated backend or Android integration success.
10. Fluent-Odia linguistic review requires separate confirmation.

## 10. Integration and Handoff Status

**Local SMS/Email regression:** PASS.

**Complete SMS-module test suite:** 118 passed, 0 failed.

**Model artifact checksum:** Verified and matched.

**Model retraining:** Not performed.

**Odia prototype regression:** PASS.

**Srusti backend integration approval:** Pending separate confirmation.

**Android end-to-end verification:** Not established by this regression report.

## 11. Conclusion

The November 17 SMS/Email regression review completed successfully.

The complete SMS-module test suite passed all 118 tests without failures. Previously implemented Indian scam-warning patterns, selected false-positive protections, email text analysis, and Odia response-contract tests remained compatible with the current code.

The local saved model artifact's SHA-256 checksum matched the previously documented reference.

No model retraining or unnecessary detector changes were required.

These results provide reproducible local testing evidence for the Drusti AI MVP while preserving the distinction between English SMS spam classification, rule-based Odia warning detection, and independently verified real-world fraud performance.

**Final Status: November 17 local SMS/Email regression and model artifact verification completed successfully.**