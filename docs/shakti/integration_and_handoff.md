# Drusti AI â€” Integration and Technical Handoff Documentation

**Project:** Drusti AI
**Developer:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Development and Odia Risk Analysis
**GitHub Repository:** `pratikshyamuduli/Drusti-AI`
**Working Branch:** `ai-sh`
**Documentation Period:** November 2026

---

## 1. Purpose

This document describes the integration responsibilities, technical interfaces, handoff requirements and recorded coordination activities associated with Shakti's SMS/Email and Odia detection components.

It explains how the Python text-analysis functionality is intended to connect with the FastAPI backend and how it relates to the URL-analysis and Flutter components.

The document distinguishes between:

- Functionality implemented by Shakti.
- Integration responsibilities assigned to other team members.
- Integration checks reported by the team.
- Features that were not independently verified end to end.

## 2. Team Responsibilities

The Drusti AI project uses separate components developed and coordinated by different team members.

| Team member | Primary responsibility |
|---|---|
| Shakti Saranjana Pradhan | SMS/Email text detector, English ML baseline, selected Indian scam-warning rules, Odia rule-based prototype, localization and detector testing |
| Srusti Swarupa | FastAPI backend, authentication, request validation, response integration and deployment |
| Debashree Behera | URL detection and URL-related analysis |
| Pratikshya Muduli | Flutter frontend, QR scanning, presentation of analysis results and team coordination |

### 2.1 Shakti's Contribution

My responsibility was to develop and test the Python text-analysis components and provide the backend owner with the required implementation details.

My work included:

1. English SMS spam-classification baseline.
2. Selected Indian scam-warning patterns.
3. Shared SMS and manually submitted email text analysis.
4. Conservative Odia rule-based detection prototype.
5. Six-field analysis response structure.
6. English and Odia warning resources.
7. Regression tests and synthetic evaluation records.
8. Model artifact verification and technical handoff documentation.

The FastAPI endpoint, authentication implementation, Flutter application and deployment were separate team responsibilities.

## 3. SMS/Email Detector Interface

**Implementation file:**

`ai/sms/text_detector.py`

**Python import:**

```python
from ai.sms.text_detector import analyze_text
```

**Function signature:**

```python
analyze_text(text, source, subject="")
```

### 3.1 Input Parameters

| Parameter | Description |
|---|---|
| `text` | SMS or email message content |
| `source` | `sms` or `email` |
| `subject` | Optional email subject; defaults to an empty string |

The documented input restrictions are:

- Text must be a string.
- Text must not exceed 5,000 characters.
- Email subject must be a string.
- Subject must not exceed 300 characters.
- Source must be `sms` or `email`.
- Invalid inputs raise `ValueError`.
- Empty message content without a subject returns `unable_to_assess`.

### 3.2 Example Usage

```python
result = analyze_text(
    text="Please share your OTP immediately",
    source="sms",
    subject=""
)

print(result)
```

The function returns a Python dictionary containing the analysis result.

## 4. Analysis Response Contract

The SMS/Email detector uses the existing six-field response structure.

| Field | Purpose |
|---|---|
| `risk_level` | Overall warning level |
| `scam_type` | Identified scam category |
| `signals` | Detected warning indicators |
| `reasons` | Explanations for the detected indicators |
| `safe_actions` | Recommended safety steps |
| `limitations` | Important limitations of the analysis |

Supported risk levels:

- `low`
- `medium`
- `high`
- `unable_to_assess`

The structure was designed to match the backend's documented `AnalysisResponse` Pydantic model.

Maintaining the same response contract allows the backend to handle the analysis result consistently.

A warning level is not proof that a message is fraudulent or safe.

## 5. SMS/Email Analysis Workflow

The documented text-analysis workflow is:

1. Receive SMS or manually submitted email text.
2. Validate the input and source.
3. Process the message using the shared text-analysis implementation.
4. Apply selected scam-warning rules.
5. Apply the English ML baseline where supported.
6. Interpret the available indicators.
7. Prepare explanations and safe actions.
8. Return the six-field analysis result.

### 5.1 English ML Baseline

The English baseline uses:

- TF-IDF feature extraction.
- Logistic Regression classification.
- UCI SMS Spam Collection training data.

It provides English ham/spam classification support.

It has not been validated as an Indian financial-fraud classifier or an Odia-language classifier.

### 5.2 Rule-Based Warning Logic

The text detector also checks selected Indian scam-warning patterns, including:

- OTP and PIN disclosure requests.
- KYC and account-restriction threats.
- Digital-arrest claims.
- Electricity-disconnection threats.
- Job advance fees.
- Courier payment demands.
- Prize-related payment demands.

These are warning indicators and are not independent proof of fraud.

### 5.3 Email Analysis

Email analysis reuses the shared text-analysis functionality.

The user submits the email subject and message body for analysis.

This does not mean that the application automatically scans Gmail or Outlook inboxes.

## 6. Odia Analysis Integration

**Implementation file:**

`ai/sms/odia_rules.py`

**Python function:**

```python
analyze_odia(text, source="sms")
```

The Odia prototype uses conservative rule-based pattern matching.

It supports selected Odia-script warning patterns and maintains the same six-field response structure.

The English ML baseline is not applied as an Odia-trained classifier.

### 6.1 Odia Integration Behaviour

| Scenario | Expected behaviour |
|---|---|
| Supported suspicious Odia pattern | High-risk warning |
| Ordinary message without supported warning | Unable to assess |
| Ambiguous Odia message | Unable to assess |
| English-only input | Unable to assess |
| Empty input | Unable to assess |
| Invalid source | Input validation error |

The Odia function accepts `sms` and `email` as source values.

Python-level email support was checked during diagnostic testing. Complete email application integration requires separate verification.

## 7. FastAPI Backend Integration Handoff

**Backend owner:** Srusti Swarupa

**Documented endpoint:**

`POST /api/analyze/text`

The original handoff provided the following integration example:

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

This is an integration example, not a replacement for the complete backend endpoint.

### 7.1 Backend Requirements Communicated During Handoff

The following requirements were documented for the backend owner:

1. Preserve Firebase ID-token authentication.
2. Preserve verified-email checks.
3. Maintain request validation and appropriate error handling.
4. Preserve existing security controls and rate limiting.
5. Handle invalid detector inputs safely.
6. Ensure the detector can be imported from the application root.
7. Avoid unnecessary logging or storage of raw user messages.
8. Load only trusted model artifacts.
9. Preserve compatibility with the six-field analysis response.

### 7.2 Integration Responsibility

Shakti's responsibility was to provide the detector implementation, response structure, model information, testing evidence and integration support.

Srusti's responsibility was to integrate the functionality into FastAPI, maintain authentication and backend controls, and handle API integration and deployment.

The handoff example documents the intended interface. It should not by itself be treated as proof of a currently deployed or production-ready endpoint.

## 8. Model Artifact Handoff

**Model version:** `sms-baseline-v0.1`

**Artifact:**

`ai/sms/sms_model.joblib`

The trained model artifact is excluded from GitHub.

Therefore, cloning or pulling the `ai-sh` branch does not automatically provide the model file.

Two methods were documented for making the model available.

### 8.1 Local Model Regeneration

The model can be regenerated using the appropriately attributed UCI SMS Spam Collection dataset.

Expected dataset path:

```text
data/raw/SMSSpamCollection
```

Training command:

```powershell
python -m ai.sms.train_model
```

Expected model output:

```text
ai/sms/sms_model.joblib
```

### 8.2 Trusted Private Transfer

The model can alternatively be transferred using an approved private method.

The receiving copy should be placed at the expected artifact path and checked against the reference SHA-256 checksum.

### 8.3 Reference Checksum

The November 18 verified reference checksum was:

```text
D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B
```

Verification command:

```powershell
Get-FileHash .\ai\sms\sms_model.joblib -Algorithm SHA256
```

**Recorded result:** PASS â€” checksum matched.

An older checksum recorded in the November 12 handoff was:

```text
C2A5A7DF6A85E4BDB42CC529E072390BC62485D510025F810D06B553351D9EEF
```

This older checksum is historical documentation and must not be substituted for the November 18 verified reference.

Only trusted Joblib artifacts should be loaded because Joblib uses pickle-based deserialization.

## 9. URL Analysis Coordination

**URL-analysis owner:** Debashree Behera

The SMS/Email detector and URL-analysis functionality are separate analysis components.

When URLs are extracted from submitted message or email content, they can be passed to the URL-analysis component for separate inspection.

The URL analysis provides its own structural warning indicators.

A low-risk URL result must not automatically override a higher-risk warning from the message text.

### 9.1 November 14 Combined Integration Verification

The November 14 bilingual QA record documented a combined Email and URL integration check performed by Srusti.

**Verification environment:** Local backend and URL modules.

<text color="success" weight="semibold" size="sm">Reported result: PASS</text>

| Component | Recorded result |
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

### 9.2 Interpretation

The reported local integration test showed that the suspicious KYC-related message retained its high-risk warning even though its extracted URL received a low structural-risk assessment.

This demonstrated the intended preservation of message-level warning information in that reported test.

**Attribution:** These integration results were reported by Srusti in the November 14 QA record. They were not independently rerun by Shakti.

### 9.3 Scope Limitations

The recorded check did not establish:

- Flutter UI presentation.
- Live deployed API readiness.
- Real-world detection accuracy.
- Complete production integration.

## 10. QR Payload Coordination

QR camera scanning and Flutter-side QR functionality were Pratikshya's responsibility.

Shakti's contribution included coordinating and reviewing synthetic decoded QR payload fixtures.

**Files:**

- `ai/sms/day4_qr_fixture_review.py`
- `docs/shakti/qr_payload_review.csv`

The fixture review covered six synthetic payload examples involving:

- HTTP/HTTPS URLs.
- Ordinary text.
- UPI URI payloads.
- Malformed URLs.
- Non-HTTP URI schemes.

**Recorded result:** 6/6 synthetic fixtures passed.

The script reviewed already-decoded payloads. It did not perform camera scanning, visit URLs, initiate payments or call the backend API.

Therefore, this fixture result must not be presented as proof that Shakti developed the Flutter QR scanner.

## 11. Testing and Verification Evidence

The following results were recorded in the November 18 release handoff.

| Test suite | Recorded result |
|---|---:|
| India-specific SMS/Email regression | 11 passed |
| Text detector regression | 19 passed |
| Day 3 regression | 17 passed |
| Localization regression | 1 passed |
| Complete SMS-module regression | 118 passed |

Complete-suite command:

```powershell
python -m pytest ai/sms/ -q
```

**Recorded November 18 result:** 118 passed, 0 failures.

The individual test-suite counts overlap with the complete suite and must not be added together.

These results establish the recorded local Python regression testing. They do not independently establish complete Android or deployed backend verification.

### 11.1 Odia Verification

The November 18 handoff also recorded:

- H001, H009 and H017 manual Odia case review: 3 of 3 passed.
- Bilingual warning JSON syntax validation: passed.
- Manual review of Odia warning translations by Shakti: completed.
- Manual review of Odia rule wording by Shakti: completed.
- Independent linguistic approval: not separately confirmed.
- Backend integration approval: pending confirmation.

### 11.2 Model Verification

The November 18 model artifact checksum matched the documented reference.

No model retraining or replacement was performed during that verification.

## 12. Android Release and Demonstration Limitations

The November 18 handoff documented installation and testing limitations.

The full-featured signed APK included an Android SMS notification listener, but Google Play Protect blocked installation on the tested Samsung device.

During emulator testing, Google Messages redacted SMS notification content, preventing complete verification of automatic SMS fraud warnings.

A temporary demonstration APK excluded the SMS notification listener.

The team reported successful testing of:

- Firebase authentication.
- Navigation.
- QR scanning.
- QR analysis.
- Consent handling.

### Presentation Restriction

Automatic SMS notification monitoring and system-level fraud alerts must not be presented as verified working features.

Local Python detector tests do not prove that automatic Android SMS monitoring was successfully verified end to end.

## 13. Outstanding Integration and Approval Items

The November 18 release handoff recorded the following items as awaiting confirmation.

| Item | Recorded status |
|---|---|
| Local SMS/Email regression | Completed |
| English model checksum verification | Passed |
| Odia manual case review | Passed |
| Odia JSON syntax validation | Passed |
| Backend compatibility and integration approval from Srusti | Pending confirmation |
| Final Android release approval from Pratikshya | Pending confirmation |
| Independent Odia linguistic approval | Not separately confirmed |
| Automatic Android SMS monitoring | Not end-to-end verified |

These statuses reflect the November 18 handoff record. They should not be treated as an updated live deployment status without fresh team confirmation.

## 14. Supporting Files

### SMS/Email and model

- `ai/sms/text_detector.py`
- `ai/sms/train_model.py`
- `ai/sms/sms_model.joblib` â€” local artifact, excluded from GitHub
- `ai/sms/test_text_detector.py`
- `docs/shakti/final_sms_model_card.md`
- `docs/shakti/day2_integration_handoff.md`

### Odia and localization

- `ai/sms/odia_rules.py`
- `ai/sms/warning_strings.json`
- `ai/sms/test_odia_rules.py`
- `ai/sms/test_odia_rules_nov16.py`
- `docs/shakti/nov18_final_odia_qa.md`

### QR and integration QA

- `ai/sms/day4_qr_fixture_review.py`
- `docs/shakti/qr_payload_review.csv`
- `docs/shakti/day4_bilingual_qa.md`
- `docs/shakti/nov18_sms_odia_release_handoff.md`

## 15. Final Handoff Summary

Shakti developed and tested the SMS/Email text-analysis functionality, English SMS spam-classification baseline, selected Indian scam-warning rules, Odia rule-based prototype and localization resources.

The detector was documented with a consistent six-field response contract and an integration example for the FastAPI backend.

The November 18 records show that the complete SMS Python regression suite passed with 118 tests and that the local English model artifact matched its documented checksum.

The November 14 QA record also reports successful local combined Email and URL integration checks performed by Srusti.

Backend ownership, Flutter QR scanning, Android application behaviour and deployment remained separate team responsibilities.

**Final status:** SMS/Email and Odia Python implementation, local testing and technical handoff documentation completed. Backend and final application-level verification must be assessed separately.