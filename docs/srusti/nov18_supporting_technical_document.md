# DRUSTI AI — SUPPORTING TECHNICAL DOCUMENT

**Project:** Drusti AI — Your Digital Eyes Against Fraud  
**Technical Coordinator:** Srusti Swarupa Mohapatra  
**Role:** Backend Development and API Integration  
**Branch:** `app-backend`  
**Assigned Work Date:** November 18, 2026  
**Document Status:** Technical draft — final team approval pending

## 1. Project Overview

Drusti AI is an Odisha-focused digital fraud-awareness application designed to help users identify potentially suspicious messages, links and QR-code destinations.

The system combines AI-based English SMS text classification, rule-based Odia risk indicators, URL analysis and explainable warnings.

Instead of simply marking content as safe or unsafe, the application provides risk levels, warning signals, reasons and recommended protective actions.

The final hackathon demonstration focuses on verified user-initiated features, including manual URL analysis, QR scanning and analysis, manual email analysis, Firebase authentication and official verification resources.

## 2. System Architecture

Drusti AI consists of three main components.

**Frontend:** A Flutter-based Android application that provides authentication, manual analysis inputs, QR scanning, explanations and safety resources.

**Backend:** A Python FastAPI service deployed on Render. It processes supported requests and returns structured analysis results.

**Detection Components:** An English SMS classification baseline, curated text-analysis rules, conservative Odia risk indicators, URL analysis and explainable warning logic.

Firebase Authentication protects the backend's analysis endpoints.

Communication between the Android application and the deployed backend uses HTTPS.

## 3. Technology Stack

| Component | Technology |
|---|---|
| Android application | Flutter and Dart |
| Backend API | Python and FastAPI |
| Authentication | Firebase Authentication |
| English SMS classification | TF-IDF and Logistic Regression |
| Odia detection | Conservative rule-based prototype |
| URL analysis | Python structural and heuristic checks |
| API validation | Pydantic |
| Rate limiting | SlowAPI |
| Deployment | Render |
| Testing | Pytest and FastAPI TestClient |
| Version control | Git and GitHub |

## 4. API Integration

The backend provides the following main endpoints:

- `GET /health` — Backend health verification.
- `POST /api/analyze/text` — Supported SMS and email text analysis.
- `POST /api/analyze/url` — Manual and QR-sourced URL analysis.
- `GET /api/verification` — Curated official verification resources.

The analysis endpoints return six standardized fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

Supported risk outcomes include Low, Medium, High and Unable to Assess.

The response contract allows the Flutter application to display consistent explanations and protective guidance.

## 5. AI/ML and Detection Implementation

### English SMS Analysis

The English SMS baseline uses TF-IDF feature extraction and Logistic Regression.

The model is based on the UCI SMS Spam Collection dataset. Its evaluation measures SMS spam classification, not general real-world fraud-detection accuracy.

The project also uses curated scam-pattern rules and supporting text-analysis logic.

### Odia Analysis

Odia detection uses conservative rule-based indicators rather than a separately trained Odia machine-learning model.

The detector is intended to identify selected suspicious patterns while preserving uncertainty for unsupported or ambiguous cases.

Shakti reported 118 passing SMS-module tests and 63 passing combined Odia regression tests for the November 17 work.

These are reported regression results, not proof of real-world detection accuracy.

### URL and QR Analysis

The URL component evaluates structural indicators and suspicious URL characteristics.

Conservative lookalike-domain checks help identify possible impersonation indicators.

QR scanning is user-initiated. When a QR code contains a supported web URL, that URL is analyzed using the existing URL analysis endpoint.

URL risk indicators do not prove that a website is fraudulent.

## 6. Backend Security and Privacy

The backend implements:

- Firebase ID-token verification.
- Verified-email requirements.
- API request validation.
- Request-body size restrictions.
- Rate limiting.
- HTTPS communication.
- Structured error responses.

The configured request-body limit is 12,000 bytes.

The configured rate limit is 20 requests per minute on protected analysis and verification endpoints.

The request-size middleware currently buffers request content before checking its actual length, so fully streaming-safe memory protection is not established.

Cross-channel hostname matching and HMAC-SHA-256 reference logic have been developed in Python.

Secure persistent Android fingerprinting must not be claimed without verified key management, consent, opt-out and deletion behavior.

## 7. November 18 Backend Testing Results

The following results were obtained from the local backend environment.

| Test | Result |
|---|---|
| Complete backend regression | 43 passed |
| Six-field response schema | PASS |
| SMS HTTP analysis | HTTP 200 |
| Email HTTP analysis | HTTP 200 |
| Manual URL HTTP analysis | HTTP 200 |
| QR-sourced URL HTTP analysis | HTTP 200 |
| Odia HTTP analysis | HTTP 200 |
| Invalid request validation | Four HTTP 422 responses |
| Request-size and rate-limit regression | 4 passed |

All five tested analysis channels returned the required six-field structure.

The suspicious Odia synthetic example returned a Low risk classification despite containing an OTP request and an account-closure threat. This is recorded as a potential missed-warning case requiring detector-quality review.

The local HTTP tests used synthetic Firebase authentication overrides. They do not independently establish successful production authentication.

## 8. Render Deployment Verification

**Backend URL:** https://drusti-ai-backend.onrender.com

**Deployment Branch:** `app-backend`

**Current Live Deployment:** `a7a781e`

**Previous Successful Deployment:** `d6cb077`

**Health Endpoint:** HTTP 200

**Missing Firebase Token:** HTTP 401

**Invalid Firebase Token:** HTTP 401

**Valid Firebase ID-Token Test:** Pending supervised verification with Pratikshya.

The current Render deployment is live and responding to health requests.

## 9. SMS Model Artifact Verification

The local model artifact exists at:

`ai/sms/sms_model.joblib`

**Local SHA-256:**

`69C422CBEADD71FD49A546FD50887250DBC6AAAC263C1D6DE8B440A3DF3E3521`

The artifact is available locally.

Confirmation that the deployed Render environment generated or loaded the same artifact remains pending build-log and authenticated runtime verification.

No model retraining or threshold modification was performed during this validation.

## 10. Android Application Testing and Release Limitations

Two Android APK versions were prepared.

**Full-featured signed APK:** Includes the SMS notification listener. Installation on the tested Samsung phone was blocked by Google Play Protect.

**Temporary Test APK:** Successfully installed and tested. It excludes the SMS notification listener.

The Android team verified Firebase authentication, navigation, QR scanning, QR analysis and consent handling in the temporary APK.

Automatic SMS notification monitoring and system-level fraud alerts were not successfully demonstrated end to end.

Therefore, they are excluded from the final working-feature demonstration.

## 11. Explainable AI and Independent Verification

Drusti AI provides structured explanations alongside its risk predictions.

The application can present warning signals, reasons, safe actions and limitations.

Official verification resources are intended to help users independently confirm suspicious claims through trusted destinations.

The application provides decision-support information rather than guaranteed fraud detection.

## 12. Current Limitations

The main limitations are:

- Automatic SMS notification monitoring is not demonstrated in the final APK.
- Odia analysis is rule-based and has limited validation coverage.
- English SMS spam accuracy does not represent overall fraud-detection accuracy.
- Structural URL indicators do not prove malicious intent.
- Production Firebase authentication with a valid test ID token remains pending verification.
- Render model artifact generation and runtime loading require additional confirmation.
- Persistent privacy-preserving fingerprinting requires separate Android verification.
- A Low risk result does not guarantee safety.

## 13. Technical Conclusion

Drusti AI demonstrates an explainable, Odisha-focused approach to digital fraud awareness.

The backend has successfully passed its November 18 regression tests, local API compatibility checks and key security validations.

The Render service is live, and its health endpoint responds successfully.

The final application demonstration will focus on verified working workflows while clearly disclosing incomplete automatic notification functionality and other limitations.

Final technical acceptance remains subject to unresolved production authentication, model-artifact and detector-quality checks.

**Prepared by:** Srusti Swarupa Mohapatra  
**Final Review:** Pending team approval