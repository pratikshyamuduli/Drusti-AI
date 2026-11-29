# Drusti AI — Final Backend Integration Report

**Date:** November 14, 2026  
**Developer:** Srusti Swarupa  
**Role:** FastAPI Backend Development and Integration  
**GitHub Branch:** `app-backend`  
**Repository:** https://github.com/pratikshyamuduli/Drusti-AI  
**Backend Deployment:** https://drusti-ai-backend.onrender.com

## 1. Overview

Drusti AI is an AI-assisted fraud-warning application designed to help users identify suspicious SMS messages, emails, links and QR-decoded URLs. The backend integrates fraud-warning detectors with Firebase-protected FastAPI endpoints and provides explainable analysis results.

## 2. Completed Backend Implementation

- Developed the FastAPI backend foundation.
- Implemented the health and verification endpoints.
- Implemented protected SMS/email text analysis.
- Implemented protected URL analysis.
- Integrated the existing text and URL detector modules.
- Integrated extracted-link analysis for message content.
- Added Firebase ID-token authentication and verified-email checks.
- Added request validation, body-size protection and rate limiting.
- Maintained the shared six-field analysis response contract.
- Prepared reproducible SMS model training for Render.
- Deployed the backend to Render.

## 3. API Endpoints

| Method | Endpoint | Authentication |
|---|---|---|
| GET | `/health` | Public |
| GET | `/api/verification` | Firebase required |
| POST | `/api/analyze/text` | Firebase required |
| POST | `/api/analyze/url` | Firebase required |

Analysis response fields:

- `risk_level`
- `scam_type`
- `signals`
- `reasons`
- `safe_actions`
- `limitations`

## 4. SMS Model Deployment

The SMS model preparation script verifies the training dataset's SHA-256 checksum and trains the existing TF-IDF and Logistic Regression baseline.

The baseline was evaluated locally using 5,157 cleaned examples and previously achieved 97.97% test accuracy. This figure is a dataset evaluation result and does not establish real-world fraud detection accuracy.

The trained model artifact is excluded from Git commits and is prepared during deployment.

The November 14 Render build logs confirmed successful downloading of the official UCI dataset, dataset integrity verification, SMS model training and successful model artifact generation. The deployed build used model version `sms-baseline-v0.1`, with 5,157 cleaned examples, 4,125 training examples and 1,032 testing examples.

The November 14 Render build logs confirmed successful downloading of the official UCI dataset, dataset integrity verification, SMS model training and successful model artifact generation. The deployed build used model version `sms-baseline-v0.1`, with 5,157 cleaned examples, 4,125 training examples and 1,032 testing examples.

Local verification confirmed that `ai/sms/sms_model.joblib` exists, has a file size of 1,333,892 bytes, and loads successfully as a scikit-learn Pipeline.

## 5. Testing Evidence

## 5. Testing Evidence

| Test | Result |
|---|---|
| Backend regression tests | **PASS — 28 passed in 10.71 seconds** |
| Render deployment | **PASS — Successful** |
| Live health endpoint | **PASS — HTTP 200, status `ok`** |
| Firebase-protected verification | **PASS — HTTP 200, confirmed by frontend developer** |
| SMS model generation in Render logs | **PASS — Model generated successfully** |
| Local SMS model availability | **PASS — 1,333,892 bytes** |
| Local SMS model loading | **PASS — scikit-learn Pipeline** |
| Local text detector analysis | **PASS — High risk, credential theft** |
| Local URL detector analysis | **PASS — Medium risk, verification-related warning** |
| Email sender-domain mismatch | **PASS — `sender_domain_mismatch` detected** |
| Unauthenticated text request | **PASS — HTTP 401** |
| Unauthenticated URL request | **PASS — HTTP 401** |
| Python syntax validation | **PASS — 5 files** |
| URL-module Day 3 tests | **PASS — 124 passed, independently reviewed** |
| Authenticated Flutter text analysis | **PASS — HTTP 200, exactly six response fields, parsing successful, Flutter display verified** |
| Authenticated Flutter URL analysis | **PASS — HTTP 200, exactly six response fields, parsing successful, Flutter display verified** |

### Final Live Flutter Integration Verification

On November 14, 2026, Pratikshya successfully completed authenticated Flutter-to-FastAPI integration testing using an existing email-verified Firebase test account.

**SMS analysis:** The `/api/analyze/text` endpoint returned HTTP 200 with exactly six required fields. The response classified the synthetic SMS as `high` risk with signals `otp_request`, `kyc_account_threat` and `urgency_pressure`. Response parsing and Flutter result display both passed.

**URL analysis:** The `/api/analyze/url` endpoint returned HTTP 200 with exactly six required fields. The URL `https://example.com/verify` was classified as `medium` risk with the signal `credential_or_urgency_words`. Response parsing and Flutter result display both passed.

Both result screens displayed the risk classification, observed reasons, detected signals, suggested safe actions and limitations. No authentication or API errors were reported.

Firebase authentication and the protected `/api/verification` endpoint had already been successfully verified previously and were not retested during these two integration checks.

Screenshots were supplied by the frontend developer as testing evidence. No Firebase credentials or tokens were shared.

### Local Detector Verification

The SMS detector successfully analyzed the synthetic message:

`Your bank KYC will be blocked. Share your OTP immediately.`

Results:

- Risk level: `high`
- Scam type: `credential_theft`
- Signals: `otp_request`, `kyc_account_threat`, `urgency_pressure`

The URL detector successfully analyzed `https://example.com/verify` and returned a medium-risk assessment with the `credential_or_urgency_words` signal.

The email link analysis test successfully detected `sender_domain_mismatch` when a sender claiming to use `paypal.com` included a link to `example.org`.

All three analyses preserved the required six-field response contract.

### Security Verification

Unauthenticated POST requests to both `/api/analyze/text` and `/api/analyze/url` returned HTTP 401, confirming that these endpoints reject requests without Firebase authentication.

The Firebase-protected verification endpoint was previously tested successfully by the frontend developer using an email-verified Firebase account.

### Remaining Integration Verification

Authenticated Flutter-to-FastAPI text and URL analysis results are pending confirmation from Pratikshya. These tests must be completed before claiming full live analysis integration.

## 6. Team Integration

**Shakti:** SMS/email fraud-warning detector and baseline model.

**Debashree:** URL analysis, link extraction, sender-domain comparison, QR-decoded URL compatibility and regression tests. PR #1 remains open for coordinated integration.

**Pratikshya:** Flutter frontend, Firebase authentication, Android testing and frontend-to-backend verification testing.

**Srusti:** Backend API, authentication, integration, backend testing and deployment.

## 7. Security and Privacy

- Protected API routes require Firebase ID tokens.
- Verified email addresses are required for protected operations.
- Analysis responses preserve the agreed API structure.
- Suspicious URLs are not visited by the URL detector.
- Requests are subject to size limits and rate limiting.
- Credentials and Firebase tokens must not be committed.
- Raw personal message content should not be logged.

## 8. Known Limitations

- Fraud-warning results are not proof of fraud or safety.
- The SMS baseline uses English spam data and is not validated for all Indian fraud patterns or Odia-language messages.
- URL structural analysis does not establish website ownership or prove malicious intent.
- Sender-domain mismatch is based on unverified sender information.
- The official verification directory is limited and requires ongoing maintenance.
- Android notification content may be redacted or omitted by the operating system.
- The latest URL-module PR has not been merged into `main`.
- Final live analysis integration results must be recorded before claiming complete frontend-backend verification.

## 9. Deployment and GitHub Evidence

Backend branch: `app-backend`

Previous backend commits:

- `c5b503b` — November 11 backend foundation
- `b742b6d` — November 12 AI detector integration
- `9313172` — November 13 link integration and regression tests
- `3020102` — November 14 reproducible SMS model preparation

Deployment service: `drusti-ai-backend`

## 10. Final Handoff

The Drusti AI FastAPI backend has been successfully deployed to Render and verified through local testing and authenticated live Flutter integration testing.

The backend regression suite passed all 28 tests. Local SMS model loading, text analysis, URL analysis, sender-domain mismatch detection and six-field response compatibility were verified.

The Render build logs confirmed successful SMS model generation. The live health endpoint returned HTTP 200, while unauthenticated requests to both protected analysis endpoints correctly returned HTTP 401.

Firebase authentication and the protected verification endpoint were previously tested successfully.

On November 14, Pratikshya completed both authenticated Flutter-to-FastAPI integration tests. The text and URL endpoints returned HTTP 200, preserved exactly six required response fields and displayed their analysis results successfully in Flutter.

The backend and frontend integration is therefore verified for the tested SMS and URL scenarios.

Debashree's URL/XAI quality audit remains under final documentation review. PR #1 remains open and has not been merged into `main`.

The project retains its documented limitations, including heuristic false positives, incomplete real-world fraud validation, English-language SMS model constraints and Android notification-access limitations.
