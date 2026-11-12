# Synthetic Scam Examples and Localization Notes

**Project:** Drusti AI  
**Developer:** Shakti  
**Date:** November 11, 2026  
**GitHub Branch:** `ai-sh`

## 1. Objective

Prepare synthetic Indian scam SMS examples and initial English/Odia warning messages for Drusti AI.

These examples support future scam-pattern recognition, explainable risk warnings, and multilingual user guidance.

## 2. Synthetic SMS Dataset

**File:** `data/synthetic_sms_examples.csv`

**Dataset Type:** Team-created synthetic examples

**Source ID:** S4

**Language:** English, with Odia examples planned or included in the dataset.

**Scam Categories:**
1. Fake bank KYC
2. OTP theft
3. Prize fraud
4. Courier fraud
5. Electricity bill scams
6. Digital arrest scams
7. Fake job offers

The synthetic examples are intended to represent suspicious and ordinary SMS patterns for testing and rule development.

All examples are invented for the Drusti AI project. No private user SMS messages were collected.

## 3. Synthetic Dataset Validation Results

**Test File:** `ai/sms/test_synthetic_data.py`

**Python Version:** 3.12.10

**Testing Framework:** pytest 9.2.0

| Test | Result |
|---|---|
| `test_synthetic_file_exists` | PASSED |
| `test_required_columns` | PASSED |
| `test_labels_are_valid` | PASSED |
| `test_synthetic_messages_are_not_empty` | PASSED |

**Total Tests:** 4  
**Passed:** 4  
**Failed:** 0  
**Execution Time:** 0.43 seconds

**Status:** Synthetic dataset structure validation completed successfully.

These tests confirm the presence and basic structure of the dataset. They do not establish the accuracy or realism of the scam classifications.

## 4. English and Odia Localization

**Localization File:** `ai/sms/warning_strings.json`

**Languages:**
- English (`en`)
- Odia (`or`)

**Warning Categories:**
- Low concern
- Medium concern
- High concern
- Unable to assess
- Possible scam detected
- Verify using an official source
- Do not share OTP or PIN
- Avoid suspicious links
- Report suspected cybercrime
- Model limitations

The localization file contains initial warning-message drafts intended for use in the Drusti AI application.

### Localization Test Results

**Test File:** `ai/sms/test_localization.py`

**Command Executed:**

`python -m pytest ai/sms/test_localization.py -v`

**Result:** PASSED

**Tests Passed:** 1  
**Tests Failed:** 0

**Status:** Localization automated test completed successfully.

The passing test confirms that the localization file satisfied the checks implemented in `test_localization.py`. It does not independently establish translation quality or complete language coverage.

**Pending:** Review the Odia translations with a fluent Odia speaker before final application integration.

## 5. Source Documentation

The project source register is maintained at:

`data/source_register.csv`

**Sources:**
- S1: UCI SMS Spam Collection — baseline training dataset.
- S2: FTC phishing guidance — reference for scam warning signs.
- S3: Indian cybercrime guidance — CERT-In and National Cyber Crime Reporting Portal.
- S4: Team-created synthetic SMS examples.

External guidance sources are used for understanding scam patterns and user-safety recommendations. They are not treated as labeled training datasets.

Exact advisory URLs, source usage, and relevant licensing requirements must be verified in the source register.

## 6. Responsible AI and Safety

- No personal or private SMS messages were collected.
- Synthetic examples are not verified real-world fraud cases.
- Suspicious indicators do not prove that a message is fraudulent.
- Ordinary-looking messages are not guaranteed to be safe.
- The baseline SMS classifier was trained on English-language data.
- Odia scam-detection performance has not been established.
- Risk warnings should provide understandable explanations and appropriate safe actions.
- The application should not present model predictions as definitive proof of fraud.

## 7. Known Limitations

1. Synthetic examples do not represent every real-world Indian scam.
2. The dataset is small and intended for initial testing.
3. The examples are not independently validated fraud reports.
4. English SMS model performance does not establish Odia performance.
5. Odia translations require human linguistic review.
6. Passing structural tests does not establish scam-detection accuracy.
7. The model may produce false positives and false negatives.

## 8. Next Steps

- Review Odia translations with a fluent Odia speaker.
- Expand India-specific scam-pattern rules.
- Prepare a reusable `analyze_text()` function.
- Coordinate the AI response format with Srusti.
- Support SMS and email analysis integration.
- Run the complete SMS test suite.
- Complete final documentation and GitHub submission.

## 9. Day 1 Progress

### Completed

- [x] Created synthetic SMS dataset.
- [x] Added required dataset columns and classification labels.
- [x] Created synthetic dataset validation tests.
- [x] Executed synthetic dataset tests successfully.
- [x] Passed all 4 synthetic dataset tests.
- [x] Prepared the English/Odia localization file.
- [x] Executed the localization automated test successfully.
- [x] Passed 1 localization test.
- [x] Updated synthetic dataset and localization documentation.

### Pending Verification

- [ ] Fluent Odia translation review.
- [ ] Final source-register verification.
- [ ] Complete SMS module test suite.
- [ ] Backend integration with Srusti.

## 10. Test Summary

| Component | Tests Passed | Tests Failed | Status |
|---|---:|---:|---|
| Synthetic SMS Dataset | 4 | 0 | PASSED |
| English/Odia Localization | 1 | 0 | PASSED |
| **Total** | **5** | **0** | **PASSED** |

**Note:** These are results from two separately executed test runs. The complete SMS test suite has not yet been verified.

## 11. Final Test Summary

**Test Date:** November 11, 2026

**Command:**
`python -m pytest ai/sms/ -v`

| Component | Tests Passed | Tests Failed |
|---|---:|---:|
| SMS Model | 3 | 0 |
| Synthetic SMS Dataset | 4 | 0 |
| English/Odia Localization | 1 | 0 |
| **Total** | **8** | **0** |

**Execution Time:** 2.23 seconds

**Final Test Status:** PASSED

All 8 SMS AI module tests passed successfully.

Odia translation quality review and backend integration remain pending.
