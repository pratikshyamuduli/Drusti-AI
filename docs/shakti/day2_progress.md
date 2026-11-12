# Drusti AI — Day 2 Progress Report

**Date:** November 12, 2026  
**Team Member:** Shakti  
**Role:** SMS/Email AI Detection  
**GitHub Repository:** https://github.com/pratikshyamuduli/Drusti-AI  
**Working Branch:** `ai-sh`  
**Project Phase:** MVP Development — Day 2

---

## 1. Today's Objectives

The main objective for November 12 was to transform the Day 1 English SMS spam classification baseline into an explainable SMS/email scam-warning detector that can be integrated into the Drusti AI FastAPI backend.

The assigned tasks were:

1. Implement a reusable SMS/email text analysis function.
2. Add explainable scam-warning rules and safety recommendations.
3. Connect the existing English SMS machine learning baseline.
4. Match the backend's six-field API response contract.
5. Create automated tests and synthetic demonstrations.
6. Document detector limitations and prepare the backend integration handoff.
7. Coordinate with Srusti, the backend developer.

## 2. Work Completed

### 2.1 SMS and Email Detector

**File:** `ai/sms/text_detector.py`

Implemented the `analyze_text()` function, which accepts SMS or email text and an optional email subject.

The detector combines predefined scam-warning patterns with the existing English SMS machine learning model.

It returns six fields:

- `risk_level`
- `scam_type`
- `signals`
- `reasons`
- `safe_actions`
- `limitations`

The supported risk levels are `low`, `medium`, `high`, and `unable_to_assess`.

### 2.2 Explainable Scam-Warning Signals

Implemented warning rules for:

- OTP or PIN disclosure requests
- KYC-related account restriction threats
- Digital arrest claims
- Electricity disconnection threats
- Job offers requiring advance fees
- Courier-related payment demands
- Prize-related payment demands
- Urgency and pressure language

Each matched rule provides an explainable signal and reason.

The rules are preliminary warning indicators, not proof that a message is fraudulent.

### 2.3 Machine Learning Integration

Integrated the Day 1 English SMS spam baseline with the new detector.

**Model version:** `sms-baseline-v0.1`  
**Algorithm:** TF-IDF + Logistic Regression  
**Training dataset:** UCI SMS Spam Collection  
**Model artifact:** `ai/sms/sms_model.joblib`

The original baseline achieved approximately **97.97% accuracy on held-out English SMS data**.

This figure does not represent validated performance on Indian scams or Odia-language messages.

### 2.4 Electricity Warning Rule Fix

During automated testing, the electricity warning test initially failed because the rule did not recognize the word `disconnected`.

Updated the regular expression to recognize additional forms of electricity disconnection language.

Reran the tests after the correction.

### 2.5 Automated Testing

**New test file:** `ai/sms/test_text_detector.py`

Created 19 automated detector tests covering:

- Required API response fields
- Valid risk levels
- OTP disclosure requests
- KYC account threats
- Digital arrest warnings
- Electricity disconnection warnings
- Email subject analysis
- ML spam warnings
- Ordinary messages
- Empty messages
- Missing model behavior
- Rule-based detection without the model
- Odia-language fallback
- Invalid input handling
- Input length limits
- Safety recommendations
- Avoiding raw-message disclosure in detector output

**Final test command:**

```powershell
python -m pytest ai/sms/ -v
```

**Final confirmed result:**

```text
27 passed
```

All 19 new detector tests and the eight existing Day 1 SMS module tests passed.

### 2.6 Synthetic Demonstration

**File:** `ai/sms/demo_text_detector.py`

Executed the demonstration using:

```powershell
python -m ai.sms.demo_text_detector
```

**Observed results:**

| Demonstration Scenario | Risk Level |
|---|---|
| Ordinary appointment SMS | `low` |
| Fake OTP request | `high` |
| Fake KYC warning | `high` |
| Digital arrest impersonation | `high` |
| Electricity disconnection threat | `high` |
| Suspicious email subject | `high` |
| Odia-language message | `unable_to_assess` |

All seven demonstrations produced the intended results.

These synthetic demonstrations are functional checks, not measurements of real-world fraud-detection accuracy.

### 2.7 Odia Language Handling

Confirmed that the detector identifies Odia characters and does not apply the English ML classifier to Odia text.

When the detector lacks sufficient supported evidence, it returns `unable_to_assess`.

Odia-language scam classification has not yet been implemented or validated.

### 2.8 Model Checksum and Private Sharing

Generated the SHA-256 checksum for the trained model.

**File:** `ai/sms/sms_model.joblib`

**SHA-256:**

```text
C2A5A7DF6A85E4BDB42CC529E072390BC62485D510025F810D06B553351D9EEF
```

Shared the trained model file with Srusti privately through WhatsApp.

The `.joblib` file remains excluded from GitHub through `.gitignore`.

Srusti still needs to verify the received file's checksum before loading it.

### 2.9 Backend Integration Handoff

**Documentation file:** `docs/shakti/day2_integration_handoff.md`

Prepared integration instructions covering:

- Detector import and function usage
- Input parameters and restrictions
- Six-field API response contract
- Model artifact requirements
- Model checksum verification
- Testing commands and results
- Odia-language limitations
- Security and privacy considerations
- Integration responsibilities

Srusti reviewed the detector interface and confirmed its compatibility with the backend API contract.

She will integrate the detector into the existing authenticated `POST /api/analyze/text` endpoint.

Backend integration and end-to-end verification are not yet confirmed complete.

---

## 3. Files Created or Updated

| File | Purpose |
|---|---|
| `ai/sms/text_detector.py` | SMS/email scam-warning detector |
| `ai/sms/test_text_detector.py` | Automated detector tests |
| `ai/sms/demo_text_detector.py` | Synthetic demonstration script |
| `docs/shakti/day2_integration_handoff.md` | Backend integration handoff |
| `docs/shakti/day2_progress.md` | Day 2 progress report |

The local `sms_model.joblib` artifact was reused from Day 1 and is intentionally excluded from GitHub.

## 4. Problems Encountered and Solutions

**Problem 1 — Electricity warning test failed**

The original rule did not recognize the word `disconnected`.

**Solution:** Updated the electricity detection regex and reran the test suite successfully.

**Problem 2 — Odia message returned `unable_to_assess`**

The English SMS model has not been validated for Odia-language classification.

**Resolution:** Confirmed this is intentional fallback behavior rather than a software error. Odia-specific scam detection remains future work.

**Problem 3 — Model file unavailable through GitHub**

The `.joblib` file is intentionally ignored by Git.

**Solution:** Shared the trained model privately with Srusti and provided its SHA-256 checksum.

## 5. Current Limitations

- The ML model is trained on English SMS spam data.
- Indian scam detection has not been evaluated on a representative real-world dataset.
- Odia-language ML classification is not supported.
- Rule-based detection may produce false positives and false negatives.
- The ML thresholds have not been calibrated for real-world fraud risk.
- A `low` result does not guarantee safety.
- An `unable_to_assess` result does not mean a message is safe.

## 6. Tasks Pending

- Complete the final November 12 GitHub commit and push to `ai-sh`.
- Send Srusti confirmation of the final 27 passing tests and pushed files.
- Await Srusti's model checksum verification.
- Support FastAPI integration and resolve detector-related issues if they occur.
- Participate in end-to-end MVP testing when the backend integration is ready.

## 7. November 13 — Planned Tasks

1. Coordinate with Srusti on backend integration progress.
2. Test SMS and email analysis through the FastAPI endpoint.
3. Help resolve detector-related integration issues.
4. Check API response compatibility and error handling.
5. Document testing outcomes and remaining limitations.

## 8. Day 2 Completion Summary

The SMS/email detector implementation, automated testing, synthetic demonstration, model-sharing preparation, and backend handoff documentation have been completed.

**Final automated tests:** 27 passed  
**Synthetic demonstrations:** 7 produced intended results  
**Model shared privately:** Yes  
**Backend integration:** Pending Srusti's implementation and verification  
**Final GitHub commit/push:** Pending at the time of this report

---

**Prepared by:** Shakti  
**Date:** November 12, 2026
