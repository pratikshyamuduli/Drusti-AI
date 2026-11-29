# Shakti â€“ Development Progress Report

**Project:** Drusti AI
**Developer:** Shakti Saranjana Pradhan
**GitHub Branch:** `ai-sh`
**Development Period:** November 11â€“18, 2026
**Role:** SMS/Email AI/ML Development and Odia Risk Analysis

---

## 1. Overview

This document consolidates the development activities, implementation progress, testing outcomes, and technical handoffs completed by Shakti for the Drusti AI project.

The work primarily covered:

- English SMS spam-classification baseline.
- SMS and manually submitted email scam-warning analysis.
- Indian scam-pattern detection rules.
- Conservative Odia scam-warning rule prototype.
- English and Odia warning-message localization.
- Synthetic dataset preparation and evaluation.
- QR payload fixture review and coordination.
- Regression testing, model verification, and backend handoff.

The progress recorded below reflects the dated development reports and evidence available during the development period.

## 2. Development Timeline

### November 11 â€“ Initial Development

The initial development work focused on the English SMS spam-classification baseline.

The baseline used:

- **Model version:** `sms-baseline-v0.1`
- **Dataset:** UCI SMS Spam Collection
- **Algorithm:** TF-IDF + Logistic Regression

The model provided the initial machine-learning component for the SMS analysis functionality.

### November 12 â€“ SMS/Email Detector Development

The English SMS baseline was connected to a reusable text-analysis function in:

`ai/sms/text_detector.py`

The `analyze_text()` function was developed to accept SMS or email text and an optional email subject.

The detector combines predefined scam-warning patterns with the English SMS machine-learning model.

Its six-field response structure is:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

Supported risk levels:

- `low`
- `medium`
- `high`
- `unable_to_assess`

The warning rules covered OTP/PIN disclosure requests, KYC-related account threats, digital-arrest claims, electricity disconnection threats, advance-fee job offers, courier-payment demands, prize-related payment demands, and urgency language.

An electricity-disconnection rule was also corrected to recognize additional wording, including the term `disconnected`.

**Testing recorded:**

- 19 new detector tests.
- 8 existing Day 1 SMS tests.
- 27 total passing tests.
- 7 synthetic demonstration scenarios produced their intended results.

The Odia input pathway was checked to ensure the English ML classifier was not applied to Odia text.

The trained model was shared privately with the backend developer, and its checksum was provided for verification.

**Integration status at this stage:** The detector interface and handoff documentation were prepared. Backend integration and end-to-end verification were still pending.

### November 13 â€“ Detector Refinement and Regression Testing

The detector rules were improved to reduce false-positive warnings.

Work included:

- Improving OTP disclosure detection.
- Preventing incorrect warnings for legitimate OTP safety advice.
- Preventing incorrect electricity warnings for scheduled maintenance notices.
- Checking malicious OTP requests mixed with legitimate safety advice.
- Adding Day 3 regression tests.
- Preserving the six-field response contract.

**Testing recorded:**

- Complete SMS module: 44 passed.
- Synthetic evaluation: 15 SMS/email cases.

The detector updates were pushed to the `ai-sh` branch under commit `1a0625e`.

Srusti confirmed that the detector changes were integrated into the `app-backend` branch.

Authenticated live SMS/email API verification remained pending.

### November 14 â€“ QA, QR Fixture Review and Handoff

The November 14 work focused on final SMS/email module QA, model verification, bilingual warning review, and documentation.

Completed activities:

- Reran the SMS regression tests: 44 passed.
- Reviewed the English SMS baseline evaluation.
- Confirmed the trained model checksum.
- Manually reviewed English and Odia warning messages with teammates.
- Verified six synthetic QR payload fixtures.
- Received confirmation from Srusti that the combined KYC email and URL scenario passed local backend verification.
- Prepared the model card, bilingual QA report, QR review, demo samples, demo beat sheet, and testing evidence.
- Completed the final November 14 documentation handoff.

**QR review scope:** The six fixtures were synthetic decoded payload examples. Camera-based QR scanning and Android QR functionality were separate frontend responsibilities.

**GitHub commit:**

`74547e0`

Commit message:

`Nov 14: Complete SMS email QA, QR fixture review and final MVP handoff`

### November 15 â€“ Odia Rule Prototype and Synthetic Dataset

Development expanded to a conservative Odia scam-warning rule prototype.

The synthetic dataset was prepared at:

`docs/shakti/nov15_odia_synthetic_cases.csv`

It contained 24 fictional examples:

- 8 suspected scam messages.
- 8 ordinary messages.
- 8 ambiguous messages.

The examples covered OTP requests, KYC threats, electricity-payment demands, job scams, prize scams, courier-payment requests, and digital-arrest claims.

A separate prototype was prepared in:

`ai/sms/odia_rules.py`

The prototype was inspected against all 24 development examples.

**Observed results:**

| Result | Count |
|---|---:|
| High risk | 8 |
| Unable to assess | 16 |
| Total | 24 |

The ordinary and ambiguous examples returned `unable_to_assess`. Ordinary OTP safety advice and electricity-maintenance examples did not trigger high-risk warnings.

Selected English SMS/email regression tests also passed:

| Test File | Result |
|---|---:|
| `test_text_detector.py` | 19 passed |
| `test_day3_regression.py` | 17 passed |
| `test_localization.py` | 1 passed |
| **Total selected tests** | **37 passed** |

Manual English regression checks covered OTP safety advice, OTP disclosure requests, electricity maintenance, electricity-payment threats, normal email, and KYC threat email.

Additional Odia unit tests, complete SMS-module tests, syntax compilation, and full-project regression verification were also recorded as completed. Their exact final counts were not included in this progress report.

### November 16 â€“ Odia Rule Refinement and Indian Regression

The Odia prototype was refined to improve conservative detection and harmless-message handling.

Work included:

- Improving protection against false positives for OTP safety instructions and selected payment safety advice.
- Adding the `odia_digital_arrest_payment` warning signal.
- Improving explainable reasons and safe-action recommendations.
- Preserving the six-field response structure.
- Adding November 16 Odia regression tests.

A separate 24-case synthetic Odia dataset was prepared:

`docs/shakti/nov16_odia_holdout_cases.csv`

It contained 8 suspected scam, 8 ordinary, and 8 ambiguous examples. The November 15 and November 16 declared template groups had zero overlap.

Case-level evaluation evidence was generated in:

`docs/shakti/nov16_odia_qa_results.csv`

**Synthetic evaluation results:**

| Metric | Result |
|---|---:|
| Total cases | 24 |
| True Positives | 8 |
| False Positives | 0 |
| Binary True Negatives (no high alert) | 8 |
| False Negatives | 0 |
| Unable to assess | 16 |

The eight ordinary examples and eight ambiguous examples returned `unable_to_assess`. The binary true-negative count does not establish that ordinary messages were safe.

**Regression results:**

| Test Category | Result |
|---|---:|
| Indian SMS/Email regression | 11 passed |
| Text detector | 19 passed |
| Day 3 regression | 17 passed |
| Localization | 1 passed |
| Combined Odia unit tests | 34 passed |
| Complete SMS module | **89 passed** |

The complete SMS-module suite finished with 89 passed and zero failures.

### November 17 â€“ Odia Release Audit and Model Verification

The existing 24 synthetic Odia examples were re-evaluated using:

`ai/sms/nov17_odia_release_audit.py`

Six additional diagnostic probes were also executed.

The results were recorded in:

`docs/shakti/nov17_odia_audit_results.csv`

**Audit results:**

| Metric | Result |
|---|---:|
| Repeated synthetic cases | 24 |
| Additional diagnostic probes | 6 |
| Total audit records | 30 |
| True Positives | 8 |
| False Positives | 0 |
| Binary True Negatives (no high alert) | 8 |
| False Negatives | 0 |
| Unable-to-assess outputs in repeated cases | 16 |

The audit also checked empty, English-only, mixed-language, suspicious, ordinary, and manually submitted email inputs.

The November 17 Odia release-audit tests recorded 29 passed. Combined Odia regression tests recorded 63 passed.

**English SMS/Email regression:**

| Test Category | Result |
|---|---:|
| Indian SMS/Email regression | 11 passed |
| Text detector | 19 passed |
| Day 3 regression | 17 passed |
| Localization | 1 passed |
| Complete SMS module | **118 passed** |

The complete SMS-module suite recorded 118 passed and zero failures.

The English model artifact was also verified.

- **Model:** `sms-baseline-v0.1`
- **File:** `ai/sms/sms_model.joblib`
- **SHA-256:** `D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

The checksum matched the documented reference.

The model was not retrained or replaced during this verification.

The November 17 model documentation and QA evidence were prepared for technical review and team handoff.

### November 18 â€“ Final QA and Release Handoff

The final local SMS/Email regression and Odia review activities were completed.

Three representative synthetic Odia cases were manually checked:

| Case | Expected Behaviour | Observed Result |
|---|---|---|
| H001 | Suspicious OTP request | `high` |
| H009 | Ordinary message without unsupported high warning | `unable_to_assess` |
| H017 | Ambiguous message with conservative uncertainty | `unable_to_assess` |

All three representative cases passed the manual review.

The six-field response contract was reviewed in the three manually inspected outputs.

The bilingual warning resource was validated using:

`python -m json.tool ai/sms/warning_strings.json`

The JSON syntax validation passed, and both English (`en`) and Odia (`or`) sections were present with matching translation keys in the displayed JSON.

The existing Odia warning translations and detection-rule wording were manually reviewed by Shakti. No wording corrections were identified. Independent linguistic approval was not separately confirmed.

**Local regression results:**

| Test Category | Result |
|---|---:|
| Indian SMS/Email regression | 11 passed |
| Text detector | 19 passed |
| Day 3 regression | 17 passed |
| Localization | 1 passed |
| Complete SMS module | **118 passed** |

The complete SMS-module suite recorded 118 passed and zero failures. Individual test counts are included within the complete suite and must not be added to its total.

The English model checksum was checked again and matched the documented reference.

**Backend update reported by Srusti:**

- Odia integration through `backend/detector_adapter.py`.
- Odia Unicode detection in the text-analysis flow.
- Six Odia backend integration tests passed.
- Complete backend regression suite: 43 passed.
- No functional differences in the compared Odia module were reported.

These backend results were reported by Srusti and were not independently rerun by Shakti. At the time of the report, the backend changes were still local to the `app-backend` branch and had not yet been pushed.

Four November 17 documentation files were verified on the `ai-sh` branch, and their commit details were shared with Srusti.

The November 18 QA reports, model release addendum, and final SMS/Odia handoff documents were prepared for GitHub submission.

## 3. Technical Work Summary

### 3.1 English SMS Classification Baseline

| Item | Details |
|---|---|
| Model version | `sms-baseline-v0.1` |
| Dataset | UCI SMS Spam Collection |
| Algorithm | TF-IDF + Logistic Regression |
| Cleaned examples | 5,157 |
| Training examples | 4,125 |
| Testing examples | 1,032 |
| Historical held-out accuracy | 97.97% |
| Model artifact | `ai/sms/sms_model.joblib` |

The 97.97% accuracy refers to the held-out English SMS ham/spam classification evaluation. It does not represent validated real-world Indian financial-fraud or Odia scam-detection accuracy.

### 3.2 SMS and Email Analysis

The shared `analyze_text()` function supports SMS text and manually submitted email subject/body analysis.

The detector combines the English ML baseline with selected scam-warning patterns and provides explainable signals, reasons, and safe actions.

Email analysis does not imply Gmail or Outlook inbox scanning.

### 3.3 Indian Scam-Pattern Rules

The documented warning themes include:

- OTP/PIN disclosure requests.
- KYC and account restriction threats.
- Digital-arrest payment threats.
- Electricity disconnection threats.
- Job offers requiring advance fees.
- Courier-related payment demands.
- Prize-related payment demands.
- Urgency and pressure language.

These patterns provide warning indicators. They do not prove that a message is fraudulent.

### 3.4 Odia Scam-Warning Prototype

The Odia component in `ai/sms/odia_rules.py` is a conservative rule-based prototype, not an Odia-trained machine-learning model.

It was evaluated using small synthetic datasets and selected manual examples.

The prototype uses the same six-field response structure as the text detector.

An `unable_to_assess` result represents uncertainty and must not be interpreted as proof that a message is safe.

### 3.5 Localization

The bilingual warning resource is:

`ai/sms/warning_strings.json`

It contains English (`en`) and Odia (`or`) warning sections.

The existing translations and detection-rule wording were manually reviewed during development. Independent linguistic approval was not separately established.

### 3.6 QR Payload Fixture Review

The QR payload review covered six synthetic decoded payload fixtures.

The review was limited to payload classification and coordination. It did not implement camera-based QR scanning, payment execution, URL visiting, or backend API calls.

Camera-based QR scanning was handled separately by the frontend team.

## 4. Testing and Verification Record

The following dated test results were recorded during development:

| Date | Verification | Recorded Result |
|---|---|---:|
| November 12 | Initial SMS module and detector tests | 27 passed |
| November 12 | Synthetic detector demonstrations | 7 intended results |
| November 13 | SMS module regression | 44 passed |
| November 13 | Synthetic SMS/Email evaluation | 15 cases |
| November 14 | SMS module regression | 44 passed |
| November 14 | QR payload fixtures | 6/6 passed |
| November 15 | Selected English regressions | 37 passed |
| November 16 | Complete SMS module | 89 passed |
| November 16 | Odia unit tests | 34 passed |
| November 17 | Complete SMS module | 118 passed |
| November 17 | Odia release-audit tests | 29 passed |
| November 17 | Combined Odia regression | 63 passed |
| November 18 | Complete SMS module | 118 passed |
| November 18 | Representative Odia manual review | 3/3 passed |
| November 18 | Bilingual JSON syntax validation | Passed |

These are historical results from their respective development dates. They are not a claim that every test was independently rerun at the time this consolidated document was prepared.

Individual test-file counts and complete-suite counts overlap. They must not be added together as independent totals.

## 5. Model Artifact Verification

The documented reference model checksum is:

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

The model artifact was verified against this SHA-256 reference on November 17 and November 18.

The `.joblib` model file was excluded from GitHub and shared privately with the backend developer.

An earlier checksum recorded in the November 12 handoff was:

`C2A5A7DF6A85E4BDB42CC529E072390BC62485D510025F810D06B553351D9EEF`

The later November 17 and November 18 reports identify the `D61C...` checksum as the matched reference for the verified model artifact.

## 6. Team Coordination and Integration

The development work involved coordination with the backend and frontend team members.

### Backend Coordination

The detector's six-field response structure and integration requirements were shared with Srusti.

Srusti reported successful backend integration testing for the Odia component on November 18, including six Odia integration tests and 43 complete backend regression tests.

Those results were team-reported and were not independently rerun by Shakti. The backend changes were reported as local and not yet pushed at that time.

### Frontend and QR Coordination

QR payload fixtures were reviewed as part of the AI-side coordination work.

Camera scanning and Android UI implementation were handled separately by the frontend team.

### Documentation and Handoff

The development reports, model documentation, regression evidence, Odia QA records, demo materials, and integration handoff information were prepared for team review.

## 7. Known Limitations and Pending Verification

1. The English ML baseline was trained on English SMS spam data.
2. Its historical accuracy does not establish real-world Indian financial-fraud detection accuracy.
3. The Odia detector is rule-based and has not been trained as an Odia ML model.
4. Odia evaluation is based on a small synthetic dataset and selected manual cases.
5. The November 17 Odia audit reused previously evaluated examples.
6. Independent fluent-Odia linguistic approval was not separately confirmed.
7. `unable_to_assess` does not mean that a message is safe.
8. Rule-based detection may produce false positives and false negatives.
9. Manually submitted email analysis does not provide inbox scanning.
10. QR payload fixture review does not establish implementation of the camera scanner.
11. Backend integration results reported by Srusti require final pushed-branch verification.
12. Automatic Android SMS notification monitoring and system-level fraud alerts were not verified as a complete working real-device flow.

## 8. Final Development Status

The recorded development work covered the English SMS baseline, reusable SMS/email analysis, Indian scam-warning rules, the Odia rule-based prototype, bilingual warning resources, synthetic QA, regression testing, model checksum verification, QR payload fixture review, and technical handoff documentation.

The complete SMS-module suite recorded 118 passing tests on November 17 and November 18.

The English model checksum matched the documented reference. The Odia prototype remained a conservative rule-based component evaluated using synthetic examples.

Backend integration test results were reported by Srusti, while final pushed-backend verification and team release approval remained separate requirements.

**Overall status:** The documented local SMS/Email development, regression testing, model verification, Odia review, and technical handoff activities were completed. Final backend push verification, team approvals, and release-level verification remained subject to confirmation.

---

**Prepared by:** Shakti Saranjana Pradhan
**Project:** Drusti AI
**Branch:** `ai-sh`