# Testing and Quality Assurance â€“ Drusti AI

**Project:** Drusti AI
**Developer:** Shakti Saranjana Pradhan
**GitHub Branch:** `ai-sh`
**Testing Period:** November 11â€“18, 2026
**Scope:** SMS/Email Analysis, English Baseline, Odia Rules, Localization and QR Payload Review

---

## 1. Purpose

This document consolidates the testing and quality assurance activities recorded during the development of the Drusti AI SMS/Email analysis components.

The testing activities covered:

- English SMS spam-classification baseline.
- SMS and manually submitted email analysis.
- Indian scam-pattern regression testing.
- False-positive protection for selected ordinary messages.
- Odia rule-based scam-warning evaluation.
- English/Odia warning-message localization.
- QR payload fixture review.
- Model artifact checksum verification.
- Response-contract verification.
- Selected backend integration evidence.

The results represent the recorded tests and observations from their respective dates. They do not establish universal scam-detection accuracy or complete application release readiness.

## 2. Testing Environment and Approach

The testing work used Python-based automated tests, synthetic message examples, manual scenario inspection, and local model verification.

The main testing framework was `pytest`.

The principal test command was:

```powershell
python -m pytest ai/sms/ -q
```

Other tests were executed individually to examine specific detector behavior, Odia rules, localization, and regression scenarios.

Testing included:

1. Automated unit and regression tests.
2. Manual inspection of selected SMS and email examples.
3. Synthetic Odia dataset evaluation.
4. Response-field and input-handling checks.
5. Model artifact SHA-256 verification.
6. QR decoded-payload fixture review.

## 3. Historical Automated Test Results

The following table summarizes the recorded results from the development period.

| Date | Test or Verification | Result |
|---|---|---:|
| November 11 | Initial SMS module tests | 8 passed |
| November 12 | SMS module and detector tests | 27 passed |
| November 13 | SMS module regression | 44 passed |
| November 14 | SMS module regression | 44 passed |
| November 15 | Selected English regression tests | 37 passed |
| November 16 | Complete SMS module | 89 passed |
| November 16 | Odia unit tests | 34 passed |
| November 17 | Odia release-audit tests | 29 passed |
| November 17 | Combined Odia regression tests | 63 passed |
| November 17 | Complete SMS module | 118 passed |
| November 18 | Complete SMS module | 118 passed |

**Latest recorded complete SMS-module result:** 118 passed, 0 failed.

The 118-test result was recorded on both November 17 and November 18.

Individual test-file results and combined-suite results overlap. They must not be added together as independent totals.

These are historical recorded results, not a claim that all tests were independently rerun while preparing this consolidated document.

## 4. English SMS/Email Regression Testing

### 4.1 Objective

The English regression tests checked whether the existing detector continued to identify selected suspicious message patterns while avoiding incorrect warning signals on selected ordinary messages.

The testing focused on:

- OTP disclosure requests.
- Ordinary OTP safety advice.
- Electricity-disconnection payment threats.
- Scheduled electricity maintenance notices.
- Bank-account and KYC threats.
- Manually submitted email content.
- Explainable warning signals.
- The existing six-field response contract.

### 4.2 Test Files and Recorded Results

| Test File | Recorded Result |
|---|---:|
| `ai/sms/test_nov16_indian_regression.py` | 11 passed |
| `ai/sms/test_text_detector.py` | 19 passed |
| `ai/sms/test_day3_regression.py` | 17 passed |
| `ai/sms/test_localization.py` | 1 passed |
| Complete `ai/sms/` suite | 118 passed |

The complete SMS-module suite includes the individual test files and other existing tests.

### 4.3 Manual Regression Scenarios

The November 15 manual review recorded the following observations:

| Scenario | Observed Risk | Triggered Signal |
|---|---|---|
| OTP safety advice | `unable_to_assess` | None |
| OTP disclosure request | `high` | `otp_request`, `urgency_pressure` |
| Scheduled electricity maintenance | `unable_to_assess` | None |
| Electricity payment threat | `high` | `electricity_disconnection_threat`, `urgency_pressure` |
| Normal email | `low` | None |
| KYC threat email | `high` | `kyc_account_threat`, `urgency_pressure` |

The two email examples executed through the manually submitted email pathway.

### 4.4 November 16 Regression Findings

The November 16 regression tests verified:

- Selected OTP disclosure requests triggered the expected warning.
- Ordinary OTP safety instructions did not trigger the tested OTP disclosure rule.
- Selected electricity-disconnection threats triggered the expected warning.
- Scheduled maintenance notices did not trigger the tested electricity threat rule.
- Selected bank/KYC threats were detected.
- Manually supplied email content remained compatible with the detector.
- The six-field response structure was preserved.

### 4.5 Interpretation and Limitations

No automated failures were recorded in the completed November 16â€“18 SMS-module test runs.

No incorrect targeted OTP or electricity warning signals were observed in the selected ordinary examples.

These observations apply only to the tested cases. They do not establish zero false positives or zero missed scams in real-world messages.

The English spam baseline was trained on English SMS data and has not been validated as a general Indian financial-fraud detector.

## 5. Odia Synthetic Dataset Evaluation

### 5.1 Dataset Preparation

The Odia evaluation work used team-created synthetic messages.

The November 15 development dataset was:

`docs/shakti/nov15_odia_synthetic_cases.csv`

The November 16 evaluation dataset was:

`docs/shakti/nov16_odia_holdout_cases.csv`

Each dataset contained 24 fictional examples.

| Category | Number of Examples |
|---|---:|
| Suspected scam | 8 |
| Ordinary | 8 |
| Ambiguous | 8 |
| **Total** | **24** |

The November 16 dataset had zero overlap between its declared template groups and the November 15 development template groups.

The datasets contain fictional examples, not collected real-world fraud messages.

### 5.2 November 15 Development Inspection

The initial Odia prototype was inspected against 24 synthetic development examples.

| Category | Total | High Risk | Unable to Assess |
|---|---:|---:|---:|
| Suspected scam | 8 | 8 | 0 |
| Ordinary | 8 | 0 | 8 |
| Ambiguous | 8 | 0 | 8 |
| **Total** | **24** | **8** | **16** |

The ordinary OTP safety-advice example and electricity-maintenance example did not trigger high-risk warnings.

All eight ambiguous examples remained `unable_to_assess`.

This was development-set inspection, not independent evaluation.

### 5.3 November 16 Synthetic Evaluation

The revised Odia rules were evaluated using the separate November 16 dataset.

**Evaluation evidence:**

- `docs/shakti/nov16_odia_qa.md`
- `docs/shakti/nov16_odia_qa_results.csv`

| Metric | Recorded Result |
|---|---:|
| True Positives (TP) | 8 |
| False Positives (FP) | 0 |
| Binary True Negatives (TN) | 8 |
| False Negatives (FN) | 0 |
| Unable to Assess | 16 |
| Total cases | 24 |

Observed risk distribution:

- 8 high-risk results.
- 16 `unable_to_assess` results.

The binary true-negative count uses the definition of an ordinary message receiving no high-risk alert. The detector returned `unable_to_assess`, not a confirmed-safe classification.

The eight ambiguous cases were excluded from binary TP/FP/TN/FN scoring.

### 5.4 November 17 Odia Release Audit

The November 17 audit used the same 24 synthetic cases previously evaluated on November 16 and added six diagnostic probes.

| Evaluation Component | Number |
|---|---:|
| Repeated synthetic cases | 24 |
| Additional diagnostic probes | 6 |
| Total audit records | 30 |
| New independent holdout cases | 0 |

The repeated 24 cases produced:

| Metric | Result |
|---|---:|
| True Positives | 8 |
| False Positives | 0 |
| Binary True Negatives | 8 |
| False Negatives | 0 |
| Unable to Assess | 16 |

The six diagnostic probes covered:

| Probe | Scenario | Observed Risk |
|---|---|---|
| P001 | Empty input | `unable_to_assess` |
| P002 | English-only safety advice | `unable_to_assess` |
| P003 | Mixed Odia/English suspicious message | `high` |
| P004 | Mixed Odia/English ordinary message | `unable_to_assess` |
| P005 | Ambiguous Odia message | `unable_to_assess` |
| P006 | Odia message through email pathway | `high` |

The additional probes were not included in the binary confusion-matrix totals.

The November 17 audit was a repeatability and diagnostic review, not an independent new fraud-detection evaluation.

### 5.5 Odia Automated Regression Results

| Test Category | Recorded Result |
|---|---:|
| November 16 combined Odia unit tests | 34 passed |
| November 17 release-audit tests | 29 passed |
| Combined Odia regression tests | 63 passed |

The 63 combined Odia tests include the 29 November 17 tests and previously existing Odia tests.

### 5.6 November 18 Manual Odia Review

Three representative synthetic cases were manually checked.

| Case | Expected Behaviour | Observed Risk | Result |
|---|---|---|---|
| H001 | Suspicious OTP request | `high` | PASS |
| H009 | Ordinary message without unsupported high warning | `unable_to_assess` | PASS |
| H017 | Ambiguous message remains uncertain | `unable_to_assess` | PASS |

All three representative cases passed the recorded manual review.

### 5.7 Odia Evaluation Limitations

1. The Odia detector is rule-based, not a separately trained Odia ML model.
2. The datasets are small and synthetic.
3. The November 17 audit reused the November 16 evaluation examples.
4. Six diagnostic probes do not constitute a new independent labeled dataset.
5. Template separation does not guarantee semantic independence.
6. Fluent-Odia linguistic validation was not independently established.
7. Dialect differences, spelling variations, paraphrasing, and mixed-language messages may affect detection.
8. Zero observed false positives or false negatives in these examples does not establish zero real-world error rates.
9. `unable_to_assess` does not mean that a message is safe.

## 6. Six-Field Response Contract Testing

The existing text-analysis response uses six fields:

| Field | Purpose |
|---|---|
| `risk_level` | Reported risk category |
| `scam_type` | Identified scam category |
| `signals` | Detected warning indicators |
| `reasons` | Explanation for the warning |
| `safe_actions` | Recommended user-safety actions |
| `limitations` | Important limitations of the analysis |

Supported risk levels:

- `low`
- `medium`
- `high`
- `unable_to_assess`

The November 16 and November 17 Odia QA tests checked preservation of the six-field structure.

Additional November 17 checks covered:

- Empty-input handling.
- English-only input.
- Invalid source rejection.
- Oversized input rejection.
- Non-string input rejection.

No response-contract test failures were recorded in the documented test runs.

The response provides warnings and recommendations, not definitive proof that a message is fraudulent or safe.

## 7. English/Odia Localization Testing

### 7.1 Localization Resource

The localization file is:

`ai/sms/warning_strings.json`

The supported language sections are:

- English (`en`)
- Odia (`or`)

### 7.2 Automated Testing

Test file:

`ai/sms/test_localization.py`

Recorded result:

**1 passed, 0 failed.**

The November 18 JSON syntax check used:

```powershell
python -m json.tool ai/sms/warning_strings.json
```

The JSON syntax validation passed.

The English and Odia sections and their matching warning keys were confirmed in the reviewed JSON.

### 7.3 Manual Review

The English and Odia warning messages were manually reviewed during development.

Shakti manually reviewed the Odia warning translations and detection-rule wording. No wording corrections were identified in the November 18 review.

Independent linguistic approval by a qualified fluent-Odia reviewer was not separately established.

### 7.4 Localization Limitations

- Passing automated localization tests does not prove translation quality.
- Translation review does not establish Odia scam-classification accuracy.
- Final app display verification is a separate frontend responsibility.

## 8. QR Payload Fixture Review

### 8.1 Purpose

The QR payload fixture review examined how selected decoded payload types should be categorized and handled within the Drusti AI workflow.

**Fixture file:**

`docs/shakti/qr_payload_review.csv`

**Review script:**

`ai/sms/day4_qr_fixture_review.py`

### 8.2 Reviewed Payload Types

| Fixture ID | Payload Type | Expected Handling |
|---|---|---|
| QR01 | HTTPS URL | Route to URL detector |
| QR02 | HTTPS URL | Route to URL detector |
| QR03 | Plain text | Show text type and limitation |
| QR04 | UPI URI | Show UPI type without safety claim |
| QR05 | Malformed URL | Unable to assess as URL |
| QR06 | Non-HTTP URI | Show non-web type |

**Recorded result:** 6/6 synthetic fixtures passed.

### 8.3 Scope and Limitations

The script reviews synthetic already-decoded payload examples.

It does not:

- Implement camera-based QR scanning.
- Execute UPI payments.
- Visit URLs.
- Make backend API calls.
- Independently verify the safety of a QR destination.

Flutter camera scanning and application-level QR handling were separate frontend responsibilities.

## 9. English Model Artifact Verification

### 9.1 Model Details

| Item | Recorded Information |
|---|---|
| Model version | `sms-baseline-v0.1` |
| Dataset | UCI SMS Spam Collection |
| Feature extraction | TF-IDF |
| Classification algorithm | Logistic Regression |
| Artifact | `ai/sms/sms_model.joblib` |
| Primary task | English SMS ham/spam classification |

### 9.2 Historical Model Evaluation

| Metric | Recorded Result |
|---|---:|
| Cleaned examples | 5,157 |
| Training examples | 4,125 |
| Testing examples | 1,032 |
| Accuracy | 97.97% |
| Spam precision | 90% |
| Spam recall | 94% |
| Spam F1-score | 92% |

Previously recorded confusion matrix:

| Actual / Predicted | Ham | Spam |
|---|---:|---:|
| Ham | 891 | 13 |
| Spam | 8 | 120 |

These figures describe the historical held-out English SMS ham/spam classification evaluation.

They do not represent real-world Indian financial-fraud accuracy or Odia scam-detection accuracy.

### 9.3 SHA-256 Verification

Verification command:

```powershell
Get-FileHash ai/sms/sms_model.joblib -Algorithm SHA256
```

**Verified reference SHA-256:**

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

The November 17 and November 18 reports recorded a matching checksum.

**Verification result:** PASS â€” MATCH.

No model retraining or replacement was performed during the November 17â€“18 verification.

The `.joblib` model artifact was excluded from the public GitHub repository and shared privately with the backend developer.

## 10. Combined Email and URL Integration QA

The November 14 bilingual QA report records a local integration check performed by Srusti.

**Date:** November 14, 2026
**Verification owner:** Srusti
**Environment:** Local backend and URL modules
**Reported status:** PASS

### Recorded Results

| Component | Observed Result |
|---|---|
| Text risk level | `high` |
| Scam category | `bank_impersonation` |
| Triggered text signal | `kyc_account_threat` |
| Extracted URL | `https://verify.other.example/login` |
| Independent URL structural risk | `low` |
| URL warning signals | None |
| Backend risk preservation | PASS |
| Six-field response contract | PASS |
| Analysis limitations preserved | PASS |

### Findings

The reported local integration check detected a suspicious KYC-related message and extracted its embedded URL for separate structural analysis.

Although the URL detector reported low structural risk, the backend preserved the high-risk text result.

This demonstrates the intended distinction between message-text warnings and URL structural assessment in the reported test.

### Scope and Limitations

- The results were reported by Srusti.
- They were not independently rerun by Shakti.
- Flutter UI presentation was not tested in this check.
- This result does not establish live deployed API readiness or real-world detection accuracy.

## 11. Android Testing and Release Limitations

The November 18 final QA records two APK testing situations.

### Full-Featured Signed APK

- Included the Android SMS notification listener.
- Installation on the tested Samsung phone was blocked by Google Play Protect.
- During emulator testing, Google Messages redacted SMS notification content.
- The complete automatic SMS warning flow was not verified end to end.

### Temporary Test APK

- Excluded the Android SMS notification listener.
- The team reported successful testing of Firebase authentication, navigation, QR scanning, QR analysis, and consent handling on the Samsung device.

### Final Testing Decision

Automatic SMS notification monitoring and system-level fraud alerts must not be described as verified working features based only on the local Python test results.

The Python SMS/Email regression suite does not independently establish automatic Android SMS monitoring.

## 12. Overall QA Summary

| Component | Recorded Status |
|---|---|
| English SMS baseline regression | PASS |
| Indian SMS/Email regression | PASS |
| Text detector regression | PASS |
| Day 3 regression | PASS |
| Localization automated test | PASS |
| Complete SMS-module suite | PASS â€” 118 tests |
| Odia unit and regression tests | PASS |
| November 16 synthetic Odia evaluation | Completed |
| November 17 Odia repeatability audit | Completed |
| November 18 representative Odia manual review | PASS â€” 3/3 |
| Bilingual JSON syntax validation | PASS |
| QR payload fixture review | PASS â€” 6/6 |
| English model checksum verification | PASS â€” MATCH |
| November 14 combined email/URL integration | PASS â€” reported by Srusti |
| Automatic Android SMS monitoring | Not verified end to end |
| Independent fluent-Odia linguistic approval | Not established |
| Final application release approval | Separate team confirmation required |

## 13. Supporting Evidence and Files

### English SMS/Email Testing

- `ai/sms/test_text_detector.py`
- `ai/sms/test_day3_regression.py`
- `ai/sms/test_nov16_indian_regression.py`
- `ai/sms/test_localization.py`

### Odia Testing

- `ai/sms/odia_rules.py`
- `ai/sms/test_odia_rules.py`
- `ai/sms/test_odia_rules_nov16.py`
- `ai/sms/test_nov17_odia_release_audit.py`
- `ai/sms/nov17_odia_release_audit.py`

### Synthetic Evaluation Evidence

- `docs/shakti/nov15_odia_synthetic_cases.csv`
- `docs/shakti/nov16_odia_holdout_cases.csv`
- `docs/shakti/nov16_odia_qa_results.csv`
- `docs/shakti/nov17_odia_audit_results.csv`

### QR and Localization

- `docs/shakti/qr_payload_review.csv`
- `ai/sms/day4_qr_fixture_review.py`
- `ai/sms/warning_strings.json`

### Model Evidence

- `docs/shakti/baseline_report.txt`
- `docs/shakti/final_sms_model_card.md`
- `ai/sms/sms_model.joblib`

### Historical Test Evidence

- `docs/shakti/evidence/nov14_sms_tests.txt`
- `docs/shakti/nov15_english_regression.md`
- `docs/shakti/nov16_indian_regression.md`
- `docs/shakti/nov16_odia_qa.md`
- `docs/shakti/nov17_sms_email_regression.md`
- `docs/shakti/nov17_odia_qa.md`
- `docs/shakti/nov18_final_sms_email_regression.md`
- `docs/shakti/nov18_final_odia_qa.md`

---

## 14. Final QA Conclusion

The recorded testing activities demonstrate that the Drusti AI SMS/Email Python module completed its documented regression testing with 118 passing tests and zero failures on November 17 and November 18.

The English model artifact matched its documented SHA-256 reference. The Odia rule-based prototype completed its synthetic evaluation and recorded regression checks. The localization resource passed its automated test and JSON syntax validation. Six synthetic QR payload fixtures passed their recorded review.

The evidence is limited to the tested examples and local Python environment. It does not establish universal scam-detection accuracy, independent Odia linguistic approval, or a fully verified automatic Android SMS monitoring flow.

The testing results should therefore be presented as evidence of the completed development and QA activities, with the documented limitations preserved.

**Prepared by:** Shakti Saranjana Pradhan
**Project:** Drusti AI
**Branch:** `ai-sh`