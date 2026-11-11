
# Drusti AI - MVP API Contract

Date: November 11, 2026
Owner: Srusti
Branch: app-backend
Version: 0.1.0

## Base URL

Local development:
http://127.0.0.1:8000

Production HTTPS URL: Not assigned yet.

## Authentication

Public:
- GET /health

Protected:
- POST /api/analyze/text
- POST /api/analyze/url
- GET /api/verification

Protected endpoints require:

Authorization: Bearer <FIREBASE_ID_TOKEN>

The backend verifies the Firebase ID token
and requires a verified email address.

## 1. Health Check

GET /health

Response:
{"status":"ok"}

## 2. Text Analysis

POST /api/analyze/text

Example request:

{
  "source": "sms",
  "text": "Verify KYC today",
  "subject": "",
  "sender": ""
}

Allowed sources: sms, email

Maximum text length: 5000 characters
Maximum subject length: 300 characters
Maximum sender length: 320 characters

For email:
- text = pasted email body
- subject = pasted email subject
- sender = optional user-provided sender

## 3. URL Analysis

POST /api/analyze/url

Example request:

{
  "source": "qr",
  "url": "https://verify-payment.example"
}

Allowed sources:
- manual
- sms
- qr
- email

Maximum URL length: 2048 characters

QR scanning uses this same URL endpoint.

## 4. Analysis Response

Example response:

{
  "risk_level": "unable_to_assess",
  "scam_type": "unknown",
  "signals": [],
  "reasons": [],
  "safe_actions": [
    "Verify independently"
  ],
  "limitations": "Detector not integrated yet."
}

Risk levels:
- low
- medium
- high
- unable_to_assess

Meaning of fields:

risk_level:
Estimated level of concern.

scam_type:
Possible scam category or unknown.

signals:
Machine-readable suspicious indicators.

reasons:
Human-readable explanations.

safe_actions:
Recommended safety precautions.

limitations:
What the analysis cannot guarantee.

Important:
Low risk does not guarantee safety.

## 5. Official Verification Directory

GET /api/verification

Example response:

{
  "services": [],
  "limitations": "Official directory curation is pending."
}

Future verified entries will contain:
- name
- official_url
- purpose
- checked_on

## 6. Error Responses

401: Missing or invalid authentication token
403: Email verification required
413: Request body too large
422: Invalid request input
429: Too many requests
503: Authentication service unavailable

On network or server failure,
Flutter must show "Unable to assess",
not "Safe".

## 7. Privacy and Security

- Do not log raw SMS or email contents.
- Do not store message history by default.
- Never commit Firebase private credentials.
- Do not automatically visit suspicious URLs.
- Use synthetic examples for initial tests.
- Do not claim guaranteed fraud detection.

## 8. Team Integration Responsibilities

Srusti:
- Backend API
- Firebase token verification
- Input validation
- Risk aggregation
- Verification directory
- Backend testing and deployment

Shakti:
- SMS and email text detector
- analyze_text(text, source, subject="")
- Text-model explanations

Debashree:
- URL detection and explainability
- analyze_url(url)
- extract_urls(text)

Pratikshya:
- Flutter frontend
- Firebase Authentication UI
- API integration
- Display of risk results

## 9. Development Schedule

November 11:
API skeleton, demo placeholders,
security foundation and API contract.

November 12:
Integrate AI detector modules.

November 13:
Complete verification directory
and Flutter integration.

November 14:
Security testing, regression testing
and release freeze.

November 15:
Final submission only.

## 10. Important Team Rule

Do not change API request or response
field names without team agreement.

All real AI analysis must be based on
actual detected indicators.

If the model is unavailable,
return "unable_to_assess".
