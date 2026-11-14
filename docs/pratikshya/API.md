# Drusti AI — MVP API Documentation
Version: 1.0 | **Source of truth for actual implemented wire contract: `docs/API_CONTRACT.md` on `app-backend`, version 0.1.0 (Nov 11, 2026).**
This document is a copy-ready integration reference; do not quietly replace existing endpoint schemas. Any conflict requires Srusti's approval and a contract change.

## 1. Base URL
Local backend: `http://127.0.0.1:8000` (local machine only; a real phone cannot access this address as the computer's backend). Hosted HTTPS URL: **not assigned yet** in Nov 11 contract. Place actual URL in environment config at integration time.

## 2. Authentication
`GET /health` is public. **All other endpoints below are protected** and require `Authorization: Bearer <FIREBASE_ID_TOKEN>` and a server-verified Firebase email address. Backend checks token validity and email verification (not only client sign-in state).

## 3. GET /health
Success 200:
```json
{"status":"ok"}
```

## 4. POST /api/analyze/text
Request content type `application/json`. Sources: `sms` or `email` only. Max `text` 5000 chars; `subject` 300; `sender` 320.
```json
{
  "source": "email",
  "text": "Update your account using https://verify-payment.example",
  "subject": "Urgent account notice",
  "sender": "alerts@example.com"
}
```
`text` is manually pasted body for email; notification preview content for supported SMS after consent; optional `sender` is an unverified claim. Email text+link reasons must be based on actual integrated detector behavior. Until models are integrated, return the contract's explicitly limited placeholder.

## 5. POST /api/analyze/url
Sources: `manual`, `sms`, `qr`, `email`. Max `url` 2048 characters. Scanned QR *web URLs* use this same route; do not invent `/api/analyze/qr`.
```json
{
  "source": "qr",
  "url": "https://verify-payment.example"
}
```
Malformed/non-HTTP destinations cannot be represented as verified safe webpages. No code should fetch/click submitted URLs during lexical analysis.

## 6. Shared JSON analysis response
This is the existing Nov 11 placeholder example (not a claim of model accuracy):
```json
{
  "risk_level": "unable_to_assess",
  "scam_type": "unknown",
  "signals": [],
  "reasons": [],
  "safe_actions": ["Verify independently"],
  "limitations": "Detector not integrated yet."
}
```
Rules:
- `risk_level`: `low|medium|high|unable_to_assess` (concern, NOT a probability).
- `scam_type`: possible pattern such as `possible_kyc`, `possible_prize`, or `unknown`; keep detector/backend enum coordination.
- `signals`: machine-readable indicators actually triggered.
- `reasons`: user-facing statements demonstrably linked to those indicators.
- `safe_actions`: specific precautions; never 'go to sender URL'.
- `limitations`: statement of what remains unknown/unsupported.
- A **low** result does not certify safety; error state maps to **unable_to_assess**, never 'safe'.

## 7. GET /api/verification
Protected. Current Nov 11 placeholder:
```json
{
  "services": [],
  "limitations": "Official directory curation is pending."
}
```
When verified, each service is planned to contain `name`, `official_url`, `purpose`, `checked_on` after backend approval. Do not fabricate institution names, domains or response details before directory implementation.

## 8. Error statuses in existing contract
| HTTP | Meaning | App behavior |
|---|---|---|
| 401 | Missing or invalid Firebase ID token | Prompt proper re-authentication |
| 403 | Email not verified | Explain verify-email requirement |
| 413 | Request body too large | Explain limits without repeating sensitive content |
| 422 | Invalid input | Show actionable validation message |
| 429 | Too many requests | Safe retry guidance; avoid request loops |
| 503 | Authentication service unavailable | `Unable to assess` / retry later |
Network failure or server error: **never** render 'Safe'. Pydantic/FastAPI may provide framework-specific error bodies; no undocumented custom error envelope is promised.

## 9. Integration examples (illustrative)
Flutter should get ID token from current verified Firebase user, attach bearer header and send JSON through HTTPS. Do not hardcode JWT, email/password, server key, or real pasted content in test commits. Source for SMS/email should match how the user supplied the content.

## 10. API change control
Only Srusti owns backend wire-schema changes. Shakti/Debashree send detector output and tests for review. Pratikshya integrates against agreed keys. Update both `API_CONTRACT.md` and `API.md` on a reviewed PR, then update API tests and mobile parsing together.

---

---

## November 14, 2026 — Deployed Backend Integration Update

### Backend Deployment

**Backend owner:** Srusti  
**Production-style test deployment:** https://drusti-ai-backend.onrender.com  
**Public health endpoint:** `GET /health`  
**Protected verification endpoint:** `GET /api/verification`  
**Protected text analysis endpoint:** `POST /api/analyze/text`  
**Protected URL analysis endpoint:** `POST /api/analyze/url`

The hosted HTTPS base URL replaces the earlier statement that no hosted URL had been assigned. The original November 11 contract remains documented above for historical reference.

### Firebase Authentication Requirement

All protected endpoints require a valid Firebase ID token for a user whose email address has been verified.

The Flutter app obtains the token from the current Firebase Authentication session and includes it in the Authorization header:

`Authorization: Bearer <Firebase ID token>`

This header format is documentation only. No real token is stored in the repository.

### Protected Verification Test

The Flutter frontend uses the existing email-verified Firebase test account to test:

`GET https://drusti-ai-backend.onrender.com/api/verification`

A successful authorized request should return HTTP 200. Whether the official verification directory is populated must be determined by inspecting the returned `services` collection.

Record actual HTTP status and directory presence in the frontend testing report after execution.

Do not print or share the Firebase token.

### Backend Failure Handling

- HTTP 401: Authentication token missing, invalid or rejected.
- HTTP 403: User is not authorized, including unverified email where enforced.
- Network unavailable: Show a request-failed message.
- HTTP 200 with an empty directory: Authentication may succeed while directory content remains incomplete.
- Unexpected response: Do not invent missing official services.
- Failed analysis request: Never display a false "Safe" result.

### Shared AI Analysis Contract

The existing six-field response contract must be preserved:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

URL format validation and email text preparation in the initial Flutter screens are local interface functions and do not independently establish that the AI analysis endpoints are integrated.

### Integration Ownership

- **Srusti:** FastAPI backend, authentication and API coordination.
- **Shakti:** SMS and email analysis module.
- **Debashree:** URL and QR-decoded URL analysis module.
- **Pratikshya:** Flutter interface, Android notification integration and client-side API connectivity.

Backend wire-contract changes require coordination with Srusti before modifying Flutter request or response handling.