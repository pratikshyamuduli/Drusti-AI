# Drusti AI — Day 3 Backend Integration Handoff

**Date:** November 13, 2026  
**Backend owner:** Srusti  
**Branch:** `app-backend`

## 1. Day 3 Scope

- Integrate Debashree's URL extraction helper.
- Integrate sender-domain comparison into SMS/email processing.
- Preserve Shakti's SMS/email detection functionality.
- Preserve the existing six-field FastAPI analysis response.
- Populate the official verification directory.
- Expand automated backend regression tests.
- Prepare the API contract for Flutter integration.

## 2. API Endpoints

| Method | Endpoint | Authentication |
|---|---|---|
| GET | `/health` | Public |
| POST | `/api/analyze/text` | Firebase ID token |
| POST | `/api/analyze/url` | Firebase ID token |
| GET | `/api/verification` | Firebase ID token |

The backend requires a verified Firebase user for protected endpoints.

There is no separate Firebase login endpoint. Flutter handles login through Firebase Authentication.

## 3. SMS/Email and URL Integration

**Text detector:** `ai/sms/text_detector.py`

**Link extraction:** `ai/url/link_extractor.py`

**Link analysis:** `ai/url/link_analysis.py`

**Backend adapter:** `backend/detector_adapter.py`

The backend combines text-analysis warnings and embedded-link warnings.

Higher-risk URL indicators can raise the combined risk level.

URL indicators cannot reduce an existing high-risk text result.

Email sender comparison is based on a user-provided sender address and is not proof of sender authenticity.

A maximum of 10 extracted links contributes to combined analysis.

The backend does not download webpages, perform DNS lookups, or visit suspicious URLs.

## 4. Six-Field API Contract

All analysis responses use:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

No additional public response fields were introduced.

## 5. Verification Directory

Two official services have been selected for the initial directory:

- National Cyber Crime Reporting Portal: https://cybercrime.gov.in/
- Reserve Bank of India Complaint Management System: https://cms.rbi.org.in/

**Reference-check date:** November 13, 2026.

The directory is manually curated and does not automatically verify arbitrary domains or identify phishing websites.

## 6. Firebase Authentication

**Project ID:** `drusti-ai-4444`

Firebase Admin SDK initialization was verified locally on November 13.

The Flutter team has prepared a verified Firebase test user.

**Real remote authentication testing:** Pending secure HTTPS backend deployment and frontend integration.

The planned tests are:

- Verified user ID token: HTTP 200
- Missing or invalid ID token: HTTP 401
- Valid token with unverified email: HTTP 403

These real-token scenarios must not be reported as complete until executed successfully.

## 7. Privacy and Security

- Do not commit Firebase private credentials.
- Do not commit the trained SMS model artifact.
- Do not log Firebase ID tokens.
- Do not store raw user messages by default.
- Do not automatically open suspicious URLs.
- Do not claim that low risk means safe.
- Use synthetic examples for initial testing.

## 8. Automated Testing

**Run command:**

`python -m pytest -q`

**Expected Day 3 result:** 28 backend tests passed.

**Actual result:** Record after running all tests.

The test suite uses simulated verified Firebase users where appropriate. These tests do not replace real Firebase ID token verification.

## 9. Remaining Integration Work

- Deploy the backend securely on Render.
- Configure Render Firebase Admin credentials securely.
- Ensure the deployed environment has the required SMS model or returns an explicit limited assessment.
- Give Pratikshya the HTTPS backend URL.
- Verify the real Firebase ID token through Flutter.
- Complete frontend-backend end-to-end testing.

Render deployment is intentionally scheduled after the November 13 backend development tasks.

## 10. GitHub Handoff

**Branch:** `app-backend`

**Day 3 commit:** Record the commit ID after the final push.

Do not merge teammates' branches or PRs without team coordination.
