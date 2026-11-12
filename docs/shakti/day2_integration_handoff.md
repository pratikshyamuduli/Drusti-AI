# Drusti AI — Day 2 SMS/Email Detector Integration Handoff

**Date:** November 12, 2026  
**Team Member:** Shakti  
**Role:** SMS and Email AI/ML Detection  
**GitHub Repository:** https://github.com/pratikshyamuduli/Drusti-AI  
**Working Branch:** `ai-sh`  
**Integration Owner:** Srusti (FastAPI Backend)

---

## 1. Purpose

This document explains how the SMS/email text detector developed by Shakti can be integrated into the Drusti AI FastAPI backend.

The detector analyzes SMS and email content, identifies suspicious patterns, provides an estimated risk level, explains warning signals, and recommends safety actions.

The detector is intended as a decision-support tool. Its output does not prove that a message is fraudulent or safe.

## 2. Detector File and Function

**File location:**

`ai/sms/text_detector.py`

**Import:**

```python
from ai.sms.text_detector import analyze_text
```

**Example usage:**

```python
result = analyze_text(
    text="Please share your OTP immediately",
    source="sms",
    subject=""
)

print(result)
```

**Function signature:**

```python
analyze_text(text, source, subject="")
```

**Parameters:**

| Parameter | Description |
|---|---|
| `text` | SMS or email message content |
| `source` | Either `"sms"` or `"email"` |
| `subject` | Optional email subject; defaults to an empty string |

**Input restrictions:**

- Text must be a string and must not exceed 5,000 characters.
- Subject must be a string and must not exceed 300 characters.
- Source must be either `sms` or `email`.
- Invalid inputs raise `ValueError`.
- Empty message content without a subject returns `unable_to_assess`.

## 3. Output Format

The detector returns a Python dictionary containing exactly six fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

**Example output:**

```json
{
  "risk_level": "high",
  "scam_type": "credential_theft",
  "signals": [
    "otp_request",
    "urgency_pressure"
  ],
  "reasons": [
    "The message asks the recipient to disclose an OTP or PIN.",
    "The message uses pressure or urgent language."
  ],
  "safe_actions": [
    "Do not share OTPs, PINs, or passwords.",
    "Verify the claim through an independently found official channel.",
    "Do not open or pay through suspicious links."
  ],
  "limitations": "Automated warning only; not proof of fraud or safety. The ML baseline was trained on English spam data, not validated Indian fraud or Odia data. English spam model applied."
}
```

**Supported risk levels:**

- `low`
- `medium`
- `high`
- `unable_to_assess`

These fields are designed to match the existing backend `AnalysisResponse` Pydantic model.

## 4. Detection Capabilities

The detector combines configurable scam-warning rules with an English-language SMS spam classification model.

**Implemented warning signals include:**

| Signal | Description |
|---|---|
| `otp_request` | Request to disclose an OTP or PIN |
| `kyc_account_threat` | KYC-related account restriction warning |
| `digital_arrest_claim` | Suspicious digital-arrest claim |
| `electricity_disconnection_threat` | Electricity disconnection or payment warning |
| `job_advance_fee` | Job offer involving advance payment |
| `courier_payment_demand` | Suspicious courier payment demand |
| `prize_fee_demand` | Prize claim involving payment |
| `urgency_pressure` | Language suggesting urgency or pressure |
| `ml_spam_pattern` | Spam-like text identified by the English ML baseline |

These signals are indicators for further verification, not proof of fraud.

## 5. Trained Machine Learning Model

**Model version:** `sms-baseline-v0.1`

**Training approach:**

- TF-IDF text vectorization
- Logistic Regression classification
- UCI SMS Spam Collection dataset

**Model artifact path:**

`ai/sms/sms_model.joblib`

**SHA-256 checksum:**

```text
C2A5A7DF6A85E4BDB42CC529E072390BC62485D510025F810D06B553351D9EEF
```

**Baseline evaluation:**

- Original dataset: 5,572 SMS messages
- Cleaned dataset: 5,157 messages
- Training examples: 4,125
- Test examples: 1,032
- Held-out English SMS classification accuracy: approximately 97.97%

This accuracy is from the original English SMS dataset. It is not a measured accuracy for Indian financial scams, multilingual messages, or real-world Drusti AI users.

## 6. Model Artifact Availability

The trained `.joblib` file is intentionally excluded from GitHub through `.gitignore`.

Therefore, pulling the `ai-sh` branch does not automatically provide the trained model.

Two supported approaches are available:

**Option A — Regenerate the model**

Obtain the appropriately attributed UCI SMS Spam Collection dataset, place it at:

`data/raw/SMSSpamCollection`

Install the required Python dependencies and run:

```powershell
python ai/sms/train_model.py
```

This generates the model locally.

**Option B — Trusted private transfer**

Transfer `sms_model.joblib` through an approved private method, place it at the expected path, and verify its SHA-256 checksum.

**Checksum verification command:**

```powershell
Get-FileHash .\ai\sms\sms_model.joblib -Algorithm SHA256
```

Only load trusted model artifacts. Joblib uses pickle-based deserialization and may execute malicious code when loading an untrusted file.

If the model is unavailable, the detector's supported warning rules can still run, but ML-based predictions will not be available.

## 7. FastAPI Integration Instructions for Srusti

The existing backend endpoint is:

`POST /api/analyze/text`

The detector should be called inside the authenticated endpoint after request validation.

**Integration example:**

```python
from ai.sms.text_detector import analyze_text as detect_text

# Inside the existing authenticated FastAPI route:
result = detect_text(
    text=payload.text,
    source=payload.source,
    subject=payload.subject,
)

return AnalysisResponse(**result)
```

This is an integration example only, not a complete replacement for the existing endpoint.

**Backend requirements:**

- Preserve Firebase ID-token authentication and verified-email checks.
- Preserve request validation and appropriate error handling.
- Preserve existing security controls and rate limiting.
- Handle invalid detector inputs safely.
- Ensure the detector can be imported from the application root.
- Avoid unnecessarily logging or storing raw user messages.
- Do not load untrusted model artifacts.

**Responsibility:** Srusti owns the FastAPI integration. Shakti owns the detector implementation and detector-related fixes.

## 8. Testing and Demonstration

**Detector test command:**

```powershell
python -m pytest ai/sms/test_text_detector.py -v
```

**All SMS module tests:**

```powershell
python -m pytest ai/sms/ -v
```

**Demonstration command:**

```powershell
python -m ai.sms.demo_text_detector
```

The seven demonstration scenarios produced the intended results:

| Scenario | Observed Risk Level |
|---|---|
| Ordinary appointment SMS | `low` |
| Fake OTP request | `high` |
| Fake KYC warning | `high` |
| Digital arrest impersonation | `high` |
| Electricity disconnection threat | `high` |
| Suspicious email subject | `high` |
| Odia message | `unable_to_assess` |

The initial test run passed 18 of 19 detector tests. The electricity warning rule was subsequently corrected to recognize `disconnected`.

**Final automated test results:** To be recorded after rerunning the complete test suite.

Demonstration results are not a substitute for evaluation on independent, representative real-world data.

## 9. Odia Language Handling

The current ML baseline is trained on English SMS messages.

The detector identifies Odia characters and deliberately avoids applying the English ML model to Odia text.

When no supported warning rule matches, it returns:

`unable_to_assess`

This behavior prevents unsupported confidence in predictions for a language on which the model has not been validated.

The project has initial English and Odia warning strings, but translated warning messages are different from Odia-language scam classification.

Odia-specific detection and human-reviewed testing remain future work.

## 10. Known Limitations

1. The ML model is trained on English spam data rather than a representative Indian scam dataset.
2. The model has not been validated for Odia or other regional languages.
3. Scam-warning rules may produce false positives or miss unfamiliar scam patterns.
4. A `low` risk level does not guarantee that a message is safe.
5. An `unable_to_assess` result means insufficient supported evidence, not that the message is harmless.
6. ML probability thresholds have not been formally calibrated for real-world fraud detection.
7. The trained model artifact must be made available separately from GitHub.

## 11. Integration Responsibilities

| Team Member | Responsibility |
|---|---|
| Shakti | SMS/email detector, model, detector tests, and integration support |
| Srusti | FastAPI endpoint, authentication, backend integration, and API testing |
| Debashree | URL detection and URL-related analysis |
| Pratikshya | Flutter app and presentation of analysis results |

## 12. Next Steps

- Confirm the final automated detector test results.
- Commit and push the detector, tests, demonstration script, and handoff documentation to `ai-sh`.
- Share the detector function details and model checksum with Srusti.
- Agree on a trusted model artifact delivery or regeneration process.
- Support Srusti during backend integration.
- Test the complete Flutter-to-backend-to-detector flow with the team.
- Document any integration issues and fixes.

---

**Handoff prepared by:** Shakti  
**Date:** November 12, 2026  
**Status:** Detector implementation and demo verified; final test confirmation and backend integration pending.
