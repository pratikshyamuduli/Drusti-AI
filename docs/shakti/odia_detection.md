# Drusti AI â€” Odia Detection and Evaluation Documentation

**Project:** Drusti AI
**Developer:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Development and Odia Risk Analysis
**GitHub Branch:** `ai-sh`
**Implementation:** Conservative rule-based Odia detection
**Documentation Period:** November 15â€“18, 2026

---

## 1. Purpose

This document describes the Odia-language scam-warning prototype developed for Drusti AI.

It consolidates the implementation approach, synthetic datasets, supported warning patterns, evaluation results, regression tests, bilingual warning resources and known limitations.

The objective is to identify selected suspicious Odia-script patterns while avoiding unsupported warnings for ordinary or ambiguous messages.

**Important:** The Odia detector is a rule-based Python prototype. It is not a separately trained Odia machine-learning model. Its synthetic evaluation results must not be presented as real-world fraud-detection accuracy.

## 2. Implementation Overview

**Implementation file:** `ai/sms/odia_rules.py`

The detector uses conservative pattern matching to identify selected suspicious Odia messages.

It does not use the English TF-IDF and Logistic Regression model to classify Odia text.

The implementation follows three principles:

1. Identify only patterns supported by the existing rules.
2. Provide explanations and safe actions corresponding to detected indicators.
3. Return `unable_to_assess` when the supported rules do not establish a high-confidence warning.

An unflagged message is not proof of safety.

## 3. Supported Scam-Warning Categories

The prototype currently supports seven warning-signal categories.

| Signal | Detection purpose | Explanation category |
|---|---|---|
| `odia_otp_disclosure_request` | Requests for OTP or PIN disclosure | Credential theft |
| `odia_account_threat` | Account restriction language combined with urgency | Bank impersonation |
| `odia_threat_payment` | Threatening claims combined with payment demands | Possible payment scam |
| `odia_job_advance_fee` | Job opportunity linked to an upfront fee | Job scam |
| `odia_prize_fee` | Prize claim linked to an upfront fee | Prize scam |
| `odia_courier_fee` | Parcel claim linked to a payment demand | Courier impersonation |
| `odia_digital_arrest_payment` | Digital-arrest claim combined with a payment demand | Possible digital-arrest scam |

These categories are implemented through specific text-pattern conditions. They do not represent a comprehensive list of all possible Odia fraud scenarios.

### 3.1 Detection Conditions

The current implementation checks selected combinations of terms and message context.

Examples include:

- OTP or PIN references combined with an explicit request to send, give or disclose the credential.
- Account or KYC references combined with threat language and urgency.
- Threat language combined with a payment demand.
- Job, prize or parcel references combined with payment demands.
- Digital-arrest references combined with a payment demand.

The OTP request logic also checks for selected prohibition terms so that simple safety advice such as "Do not share your OTP" does not automatically trigger the disclosure-request warning.

Payment-prohibition phrases are also checked to reduce incorrect payment-threat warnings.

## 4. Input Validation and Processing

The function used by the implementation is:

```python
analyze_odia(text, source="sms")
```

Supported source values:

- `sms`
- `email`

The function performs the following checks:

| Validation | Behaviour |
|---|---|
| Source validation | Rejects sources other than SMS and email |
| Input type | Requires a string |
| Input length | Maximum 5,000 characters |
| Whitespace | Normalizes repeated whitespace |
| Empty input | Returns `unable_to_assess` |
| Odia-script detection | Checks for characters in the Odia Unicode range |
| No detected Odia script | Returns `unable_to_assess` |

The implementation uses the Unicode range `U+0B00â€“U+0B7F` to identify Odia-script content.

The same function can process SMS or email text through its `source` parameter. This confirms Python-level function support; it does not independently prove the complete Android or backend email workflow.

## 5. Risk Levels and Response Behaviour

The Odia prototype currently produces two risk-level outcomes for valid inputs:

| Risk level | Meaning |
|---|---|
| `high` | At least one supported suspicious pattern was detected |
| `unable_to_assess` | No supported high-confidence warning pattern was identified |

The prototype does not currently produce `low` or `medium` results for its Odia analysis.

`unable_to_assess` does not mean that a message is safe or confirmed legitimate.

### 5.1 Six-Field Response Contract

The implementation preserves the existing six-field analysis response:

| Field | Purpose |
|---|---|
| `risk_level` | Assessment level |
| `scam_type` | Corresponding warning category |
| `signals` | Detected rule identifiers |
| `reasons` | Plain-language explanations |
| `safe_actions` | Recommended safety steps |
| `limitations` | Assessment limitations |

Each detected signal has a corresponding explanation and safe action defined in `SIGNAL_DETAILS`.

When no signal is detected, the response explains that no supported high-confidence Odia warning pattern was identified and that this does not establish safety.

The general safe action is to verify claims through independently located official channels.

## 6. Synthetic Dataset Development

The Odia prototype was developed and tested using team-created synthetic messages.

No real personal SMS messages, account credentials or private financial information were used in these datasets.

### 6.1 November 15 Development Dataset

**File:** `docs/shakti/nov15_odia_synthetic_cases.csv`

| Category | Number of messages |
|---|---:|
| Suspected scam | 8 |
| Ordinary | 8 |
| Ambiguous | 8 |
| **Total** | **24** |

The dataset used IDs O001â€“O024 and included fields for message ID, channel, language, text, label, theme, source, template group and review status.

Its examples covered OTP, KYC, payment, electricity, job, prize, courier and digital-arrest scenarios.

Structural verification confirmed:

- 24 records.
- 24 unique message IDs.
- Correct CSV headers.
- No missing required fields.
- An 8/8/8 category distribution.

### 6.2 November 15 Development-Set Evaluation

The initial prototype was inspected against the same 24 development examples.

| Category | Total | High | Unable to assess |
|---|---:|---:|---:|
| Suspected scam | 8 | 8 | 0 |
| Ordinary | 8 | 0 | 8 |
| Ambiguous | 8 | 0 | 8 |
| **Total** | **24** | **8** | **16** |

Observed findings:

1. All eight intended suspicious examples produced high-risk warnings.
2. None of the eight ordinary examples produced a high-risk warning.
3. All eight ambiguous examples returned `unable_to_assess`.
4. The OTP safety-advice example did not trigger the OTP disclosure rule.
5. The electricity-maintenance example did not trigger the electricity-payment rule.
6. The digital-arrest example was initially identified through a general threat-and-payment indicator.
7. All 24 cases completed without runtime errors.

These were development-set observations, not an independent evaluation.

## 7. November 16 Template-Separated Evaluation

**File:** `docs/shakti/nov16_odia_holdout_cases.csv`

A separate 24-message synthetic evaluation set was prepared for November 16.

| Category | Number of messages |
|---|---:|
| Suspected scam | 8 |
| Ordinary | 8 |
| Ambiguous | 8 |
| **Total** | **24** |

The dataset used IDs H001â€“H024.

The reported template-group overlap with the November 15 development examples was zero.

However, both datasets covered similar broad scam themes. Template separation does not guarantee complete semantic independence.

### 7.1 Recorded Evaluation Results

| Metric | Result |
|---|---:|
| True positives (TP) | 8 |
| False positives (FP) | 0 |
| True negatives (TN) | 8 |
| False negatives (FN) | 0 |
| Unable to assess | 16 |
| Total evaluated | 24 |

<text color="secondary" size="xs">The binary confusion-matrix scoring used the eight suspected-scam and eight ordinary cases. The eight ambiguous cases were excluded.</text>

The eight ordinary examples returned `unable_to_assess`, not a confirmed-safe classification. Therefore, the eight TN cases represent ordinary examples without high-risk alerts, not proof of safety.

### 7.2 Representative Findings

| Case | Scenario | Observed result |
|---|---|---|
| H001 | OTP disclosure request | High |
| H002 | KYC/account threat | High |
| H003 | Electricity payment threat | High |
| H004 | Job advance fee | High |
| H005 | Prize fee | High |
| H006 | Courier fee | High |
| H007 | Digital-arrest payment | High |
| H008 | Account restriction and OTP | High |
| H009â€“H016 | Ordinary messages | Unable to assess |
| H017â€“H024 | Ambiguous messages | Unable to assess |

The November 16 test also checked that the digital-arrest scenario produced its specific signal, `odia_digital_arrest_payment`.

## 8. November 17 Release Audit

**Implementation:** `ai/sms/nov17_odia_release_audit.py`

The November 17 audit checked repeatability of the existing rules, the six-field response contract and additional diagnostic inputs.

It did not introduce a new Odia ML model or retrain the English SMS model.

### 8.1 Audit Scope

| Component | Number |
|---|---:|
| Repeated November 16 synthetic cases | 24 |
| Additional diagnostic probes | 6 |
| Total audit records | 30 |
| New independent holdout cases | 0 |

The repeated 24 cases retained the original distribution of eight suspected-scam, eight ordinary and eight ambiguous messages.

### 8.2 Repeated Evaluation Results

| Metric | Result |
|---|---:|
| True positives | 8 |
| False positives | 0 |
| True negatives â€” no high alert on ordinary examples | 8 |
| False negatives | 0 |
| Ambiguous cases excluded from binary scoring | 8 |
| Unable-to-assess outputs | 16 |

These are repeated results from the same November 16 synthetic cases, not a new independent evaluation.

### 8.3 Additional Diagnostic Probes

| Probe | Scenario | Observed result |
|---|---|---|
| P001 | Empty input | Unable to assess |
| P002 | English-only safety advice | Unable to assess |
| P003 | Mixed Odia/English suspicious message | High |
| P004 | Mixed Odia/English ordinary message | Unable to assess |
| P005 | Ambiguous Odia message | Unable to assess |
| P006 | Odia message through email pathway | High |

The six probes were diagnostic checks and were not included in the confusion-matrix totals.

The email probe established that the Python function could process the supplied Odia text with `source="email"`. It did not independently verify the application's email screen or backend integration.

### 8.4 Automated Test Results

**Release-audit test command:**

```powershell
python -m pytest ai/sms/test_nov17_odia_release_audit.py -q
```

**Recorded result:** 29 passed.

**Combined Odia regression command:**

```powershell
python -m pytest ai/sms/test_odia_rules.py ai/sms/test_odia_rules_nov16.py ai/sms/test_nov17_odia_release_audit.py -q
```

**Recorded result:** 63 passed.

The 63-test combined run includes the 29 release-audit tests. The counts must not be added together.

## 9. November 18 Final Odia QA

The November 18 review covered representative manual cases, bilingual warning resources and release limitations.

### 9.1 Manual Case Review

Three representative synthetic cases were manually reviewed.

| Case | Expected category | Observed risk | Result |
|---|---|---|---|
| H001 | Suspected scam | High | PASS |
| H009 | Ordinary | Unable to assess | PASS |
| H017 | Ambiguous | Unable to assess | PASS |

**Manual review result: 3 of 3 passed.**

- H001 produced the expected OTP-disclosure warning.
- H009 did not produce an unsupported high-risk warning.
- H017 remained uncertain instead of receiving an unsupported high-risk classification.

These are manual case-review results, not an independent new dataset evaluation.

### 9.2 November 18 Regression Status

The November 18 documentation recorded the combined Odia regression rerun as pending terminal confirmation.

The previous November 17 result of 63 passed is historical evidence and must not be presented as a new November 18 test result.

### 9.3 November 18 Automated Contract Status

The manual review confirmed that the three displayed outputs contained the six expected fields and supported risk levels.

A separate automated 24-case contract verification was still marked pending confirmation in the November 18 record.

## 10. English and Odia Warning Resources

**File:** `ai/sms/warning_strings.json`

The localization resource contains two language sections:

- `en` â€” English.
- `or` â€” Odia.

Both sections contain the same 11 keys.

| Key | Purpose |
|---|---|
| `app_name` | Application name |
| `risk_low` | Low-risk label |
| `risk_medium` | Medium-risk label |
| `risk_high` | High-risk label |
| `risk_unknown` | Unable-to-assess label |
| `possible_scam` | Possible-scam warning |
| `verify_officially` | Independent verification guidance |
| `dont_share_otp` | OTP/PIN safety guidance |
| `dont_click` | Suspicious-link guidance |
| `report_fraud` | Reporting guidance |
| `limitations` | Warning limitation statement |

### 10.1 JSON Validation

**Command:**

```powershell
python -m json.tool ai/sms/warning_strings.json
```

**Recorded November 18 result:** PASS â€” the JSON was successfully parsed and formatted.

### 10.2 Key Parity

The displayed JSON contains 11 English keys and 11 matching Odia keys.

The separate automated key-parity command was recorded as pending confirmation in the November 18 QA document.

### 10.3 Linguistic Review

The Odia warning translations and detection-rule wording were manually reviewed during development.

However, independent linguistic validation or formal approval by a qualified fluent-Odia reviewer has not been established.

Automated JSON validation and matching keys do not establish translation accuracy.

## 11. Regression Test Coverage

The Odia unit and regression tests cover:

- Explicit suspicious OTP requests.
- KYC and account-threat patterns.
- Threatening payment demands.
- Job-related advance fees.
- Prize-related fees.
- Courier payment demands.
- Digital-arrest payment patterns.
- Ordinary OTP safety advice.
- Electricity-maintenance notices.
- Ordinary parcel and job notifications.
- Ambiguous messages.
- Empty input.
- English-only input.
- Email source handling.
- Invalid source rejection.
- Oversized input rejection.
- Six-field response structure.
- Signal-to-reason and signal-to-action mapping.
- Uncertainty and limitation messaging.

The tests verify the expected behaviour for their selected examples. They do not establish complete language coverage or real-world detection reliability.

## 12. Known Limitations

1. The Odia detector is rule-based, not a trained Odia machine-learning model.
2. The English SMS ML model was trained on English spam data and is not an Odia-trained classifier.
3. The evaluation datasets are small and entirely synthetic.
4. November 17 repeated the November 16 cases rather than introducing a new independent holdout.
5. The November 18 manual review covered three representative examples.
6. Template-group separation does not guarantee complete semantic independence.
7. Odia dialects, spelling differences, paraphrasing and mixed-language messages may affect rule coverage.
8. The rules cover selected warning patterns, not every possible scam.
9. Zero observed false positives or false negatives in selected synthetic examples does not establish zero real-world error rates.
10. `unable_to_assess` does not mean that a message is safe or legitimate.
11. Automated tests do not establish fluent-Odia linguistic approval.
12. Python-level email support does not independently establish full email application integration.
13. Local Python tests do not independently verify complete Android or deployed backend integration.

## 13. Integration and Approval Status

| Item | Recorded status |
|---|---|
| Odia rule-based Python prototype | Implemented |
| November 15 synthetic development dataset | Structurally verified |
| November 16 template-separated synthetic evaluation | Completed |
| November 17 repeatability audit | Completed |
| November 17 release-audit tests | 29 passed |
| Combined November 17 Odia regression | 63 passed |
| November 18 manual case review | 3 of 3 passed |
| November 18 JSON syntax validation | Passed |
| November 18 regression rerun | Pending terminal confirmation |
| November 18 automated 24-case contract check | Pending confirmation |
| Automated English/Odia key-parity command | Pending confirmation |
| Independent fluent-Odia linguistic approval | Not established |
| Srusti's backend integration approval | Not established |
| End-to-end Android Odia verification | Not established |

## 14. Supporting Files and Evidence

### Implementation and tests

- `ai/sms/odia_rules.py`
- `ai/sms/test_odia_rules.py`
- `ai/sms/test_odia_rules_nov16.py`
- `ai/sms/nov17_odia_release_audit.py`
- `ai/sms/test_nov17_odia_release_audit.py`
- `ai/sms/warning_strings.json`

### Datasets and QA records

- `docs/shakti/nov15_odia_synthetic_cases.csv`
- `docs/shakti/nov16_odia_holdout_cases.csv`
- `docs/shakti/nov17_odia_audit_results.csv`
- `docs/shakti/nov15_odia_review.md`
- `docs/shakti/nov16_odia_qa.md`
- `docs/shakti/nov17_odia_qa.md`
- `docs/shakti/nov18_final_odia_qa.md`

These original records should remain available until the consolidated document and its evidence references have been verified.

## 15. Final Conclusion

The Odia detection work produced a conservative rule-based prototype with seven selected warning-signal categories and a consistent six-field response structure.

The November 15 development examples, November 16 template-separated synthetic evaluation, November 17 repeatability audit and November 18 manual review provide a documented history of prototype testing.

The recorded November 17 combined Odia regression suite completed with 63 passed tests. The November 18 manual review completed with three of three representative cases passing, and the bilingual JSON syntax check passed.

These results support the implementation and testing of a limited Odia warning prototype. They do not establish real-world Odia fraud-detection accuracy, independent linguistic approval or complete application integration.

**Final status:** Odia rule-based prototype implemented and synthetic QA documented. Further linguistic validation, pending test confirmation and backend integration approval remain separate requirements.