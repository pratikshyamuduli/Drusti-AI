# Drusti AI â€” November 18 Final SMS/Email Regression Report

**Date:** November 18, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`
**Model Version:** `sms-baseline-v0.1`

## 1. Objective

The objective of the November 18 final SMS/Email regression review was to verify the existing English SMS spam-classification model, confirm the functionality of Indian scam-warning rules, check previously addressed false-positive scenarios, and ensure that the model and detector remain stable before the Drusti AI release freeze.

The review also included verification of the saved model artifact using SHA-256 and confirmation of the existing six-field analysis response contract.

No new model training, retraining, detection thresholds, or scam categories were introduced.

## 2. November 18 Automated Regression Results

The existing Python regression tests were executed in the project's virtual environment.

All tests matched the previously recorded November 17 results.

| Test Category | November 18 Result | Status |
|---|---|---|
| Indian SMS/Email regression | 11 passed | PASS |
| Text detector regression | 19 passed | PASS |
| Day 3 regression | 17 passed | PASS |
| Localization regression | 1 passed | PASS |
| Complete SMS-module test suite | **118 passed** | **PASS** |

**Total failures in the complete SMS-module suite:** 0

### Complete SMS Module Test

Command executed:

`python -m pytest ai/sms/ -q`

**Actual November 18 result:** 118 passed.

The complete SMS-module suite includes the individual regression tests and the Odia tests. Therefore, individual test counts must not be added to the complete-suite total.

The successful results confirm that no regression failures were observed in the tested local Python functionality.

## 3. English SMS/Email Regression Scenarios

### 3.1 OTP Disclosure Requests

The regression tests verified that supported suspicious messages requesting disclosure of an OTP or PIN trigger the appropriate warning signal.

The detector uses the `otp_request` signal for recognized OTP-disclosure requests.

**Result:** PASS

### 3.2 Ordinary OTP Safety Advice

The regression tests checked selected legitimate messages advising users not to share OTPs.

These messages should not incorrectly trigger the suspicious OTP-disclosure warning.

**Result:** PASS

### 3.3 Electricity Disconnection Threats

The tests verified selected suspicious messages involving urgent electricity-disconnection threats.

The detector recognizes the supported warning signal:

`electricity_disconnection_threat`

**Result:** PASS

### 3.4 Scheduled Electricity Maintenance

The regression tests checked selected ordinary electricity-maintenance notices.

These messages should not incorrectly trigger the electricity-disconnection threat signal.

**Result:** PASS

### 3.5 Bank Account and KYC Threats

The tests verified selected messages involving account restrictions, KYC threats, and suspicious urgency.

The detector uses the supported signal:

`kyc_account_threat`

**Result:** PASS

### 3.6 Manual Email Text Analysis

The regression tests verified the existing manually supplied email-text analysis pathway.

The Python detector supports analysis of an email body and an optional subject.

**Result:** PASS

These local tests do not establish automatic Gmail or Outlook inbox monitoring.

### 3.7 Explainable Risk Assessment

The regression tests verified that the detector continues to return the expected structured analysis fields, warning indicators, reasons, recommended safe actions, and limitations.

**Result:** PASS

## 4. English SMS Model Information

The existing English SMS classification model uses:

**Dataset:** UCI SMS Spam Collection

**Feature Extraction:** TF-IDF

**Classification Algorithm:** Logistic Regression

**Model Version:** `sms-baseline-v0.1`

**Model Artifact:** `ai/sms/sms_model.joblib`

### Previously Recorded Dataset Information

| Description | Value |
|---|---:|
| Cleaned dataset examples | 5,157 |
| Training examples | 4,125 |
| Testing examples | 1,032 |

### Previously Recorded Model Evaluation

| Metric | Result |
|---|---:|
| Held-out English spam-classification accuracy | 97.97% |
| Spam precision | 90% |
| Spam recall | 94% |
| Spam F1-score | 92% |

### Previously Recorded Confusion Matrix

| Actual / Predicted | Ham | Spam |
|---|---:|---:|
| Ham | 891 | 13 |
| Spam | 8 | 120 |

These evaluation results were previously documented in:

- `docs/shakti/baseline_report.txt`
- `docs/shakti/final_sms_model_card.md`

The November 18 regression review did not involve retraining or evaluating the model on a new independent dataset.

The 97.97% accuracy refers only to the held-out English SMS ham/spam classification task.

It must not be described as verified financial fraud-detection accuracy, Odia classification accuracy, or real-world Odisha-specific performance.

## 5. Model SHA-256 Verification

The saved English SMS model artifact was verified using SHA-256.

**Command executed:**

`Get-FileHash ai/sms/sms_model.joblib -Algorithm SHA256`

### Previously Documented SHA-256

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

### November 18 Verification Result

**SHA-256:** `D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

**Checksum comparison:** MATCH

The saved model artifact matched the previously documented reference checksum.

This supports the conclusion that the local model artifact remained unchanged relative to the recorded reference.

**Model retraining:** Not performed.

**Model replacement:** Not performed.

## 6. Six-Field Analysis Response Contract

The SMS/Email detector preserves the existing six-field response structure:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The complete SMS-module regression suite passed without response-contract test failures.

The detector communicates warning indicators and uncertainty rather than definitive proof of fraud.

An unflagged or low-risk result does not guarantee that a message is safe.

## 7. Odia Regression Compatibility

The complete SMS-module test suite also includes the existing conservative Odia rule-based detector.

The Odia prototype is separate from the trained English SMS spam-classification model.

### Previously Verified Odia Results

| Metric | Result |
|---|---:|
| True positives | 8 |
| False positives | 0 |
| Binary true negatives â€” ordinary, no high alert | 8 |
| False negatives | 0 |
| Unable to assess | 16 |

These results were obtained using selected synthetic Odia examples.

The ordinary cases returned `unable_to_assess`, not a confirmed-safe classification.

The November 17 release audit repeated the previously evaluated examples and added diagnostic probes.

The Odia detector has not been independently validated for real-world Odia fraud detection.

## 8. November 18 Regression Findings

The November 18 regression review produced the following results:

- Indian SMS/Email regression: 11 passed.
- Text detector regression: 19 passed.
- Day 3 regression: 17 passed.
- Localization regression: 1 passed.
- Complete SMS-module regression: 118 passed.
- Complete-suite failures: 0.
- Model SHA-256 mismatch: None.
- Model retraining: Not performed.

No automated regression failures were observed during the completed November 18 tests.

These results confirm stability within the tested local Python scenarios. They do not establish that the entire application is free from bugs.

## 9. Android APK and Release Clarification

The Drusti AI team tested two Android APK versions.

### Full-Featured Signed APK

The full-featured signed APK contains the Android SMS notification listener.

However, Google Play Protect blocked installation on the tested Samsung phone.

During emulator testing, Google Messages redacted SMS notification content, preventing verification of the complete automatic fraud-warning flow.

### Temporary Test APK

The temporary test APK excludes the SMS notification listener.

The team reported successful Samsung-device testing of Firebase authentication, navigation, QR scanning, QR analysis, and consent handling.

### Final Presentation Decision

Automatic SMS notification monitoring and system-level fraud alerts must not be presented as verified working features in the final hackathon PPT or demonstration video.

The successful Python SMS/Email regression tests do not independently establish working automatic Android SMS monitoring.

## 10. Limitations

1. The trained model is an English SMS ham/spam classifier, not a general fraud-detection model.
2. The English model's held-out accuracy does not represent real-world financial scam-detection accuracy.
3. The Indian scam-warning regression tests cover selected scenarios only.
4. The Odia detector is a limited rule-based prototype and not a trained Odia ML model.
5. Synthetic Odia evaluation results cannot establish real-world accuracy.
6. Unknown scam patterns and unfamiliar wording may produce missed warnings.
7. Some legitimate messages may trigger warning indicators.
8. A low-risk or unflagged message is not guaranteed to be safe.
9. Local Python regression tests do not independently verify authenticated backend or Android integration.
10. Manual email-text analysis does not establish automatic email inbox monitoring.
11. Automatic Android SMS notification monitoring remains unverified and excluded from the final temporary test APK.
12. Fluent-Odia linguistic approval requires separate confirmation.

## 11. Integration and Handoff Status

| Item | Status |
|---|---|
| English SMS model regression | PASS |
| Indian SMS/Email regression | PASS |
| Text detector regression | PASS |
| Day 3 regression | PASS |
| Localization regression | PASS |
| Complete SMS-module regression | PASS â€” 118 tests |
| Model SHA-256 verification | PASS â€” MATCH |
| Model retraining | Not performed |
| Odia rule-based prototype | Existing implementation |
| Srusti backend integration approval | Pending separate confirmation |
| Android end-to-end SMS monitoring | Not verified |
| Final project release approval | Pending separate confirmation |

## 12. Supporting Evidence

The following files contain the existing model, detector and regression evidence:

- `ai/sms/text_detector.py`
- `ai/sms/sms_model.joblib`
- `ai/sms/test_nov16_indian_regression.py`
- `ai/sms/test_text_detector.py`
- `ai/sms/test_day3_regression.py`
- `ai/sms/test_localization.py`
- `ai/sms/odia_rules.py`
- `docs/shakti/baseline_report.txt`
- `docs/shakti/final_sms_model_card.md`
- `docs/shakti/nov17_sms_email_regression.md`
- `docs/shakti/nov17_odia_qa.md`

## 13. Conclusion

The November 18 final SMS/Email regression review was completed successfully.

The complete SMS-module test suite passed all 118 tests without failures. The existing Indian scam-warning rules, selected false-positive protections, manual email-text analysis, and response-contract tests remained compatible with the current implementation.

The English SMS model's SHA-256 checksum matched the previously documented reference value.

No retraining, model replacement, or unnecessary detection-rule changes were required.

The results provide reproducible local testing evidence for the Drusti AI MVP while preserving the distinction between English SMS spam classification, limited rule-based Odia warning detection, and independently verified Android functionality.

**Final Status: November 18 local SMS/Email regression and model artifact verification completed successfully. Backend integration and final release approvals remain subject to separate confirmation.**