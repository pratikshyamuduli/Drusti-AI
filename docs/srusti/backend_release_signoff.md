# Drusti AI — November 18 Backend Release Sign-off

**Name:** Srusti Swarupa Mohapatra  
**Role:** Backend Development and API Integration  
**Branch:** `app-backend`  
**Assigned Date:** November 18, 2026  
**Validation Evidence:** November 18–19, 2026  
**Status:** APPROVED WITH CAVEATS for documented backend release candidate; final team sign-off pending

## 1. Final Backend Validation

- Complete backend regression: **43 passed in 11.27s**
- Six-field API schema: **PASS**
- SMS HTTP analysis: **200 — PASS**
- Email HTTP analysis: **200 — PASS**
- Manual URL HTTP analysis: **200 — PASS**
- QR-sourced URL HTTP analysis: **200 — PASS**
- Odia HTTP analysis: **200 — PASS for API contract**
- Invalid input validation: **4 cases passed**
- Request-size and rate-limit regression: **4 passed in 2.98s**

The targeted security tests are part of the existing backend regression suite, not additional unique tests.

**Detector-quality observation:** The suspicious synthetic Odia OTP message returned Low risk. This is a potential missed warning and requires review with Shakti.

## 2. Deployment Verification

**Backend:** https://drusti-ai-backend.onrender.com

- Render deployment: **Live**
- Health endpoint: **HTTP 200**
- Missing Firebase token: **HTTP 401**
- Invalid Firebase token: **HTTP 401**
- Valid Firebase ID-token test: **PENDING**
- Current deployed commit: `a7a781e`
- Previous successful deployment: `d6cb077`
- Rollback performed: **No**

## 3. SMS Model Verification

**Local artifact:** `ai/sms/sms_model.joblib`

**Local SHA-256:**

`69C422CBEADD71FD49A546FD50887250DBC6AAAC263C1D6DE8B440A3DF3E3521`

The local artifact exists.

Render model-generation evidence and authenticated runtime model use remain unverified until the relevant deployment build logs and live test are confirmed.

## 4. Supporting Technical Documentation

**Document:** `docs/srusti/nov18_supporting_technical_document.md`

**Status:** Draft prepared and saved.

The document includes system architecture, technology stack, AI/ML components, API integration, security, privacy, testing, deployment evidence and known limitations.

Final team review and PDF approval are pending.

## 5. Technical Review and Team Coordination

**Debashree:** November 17 URL/XAI abstract contribution previously approved with a release clarification. Final November 18 evidence review remains pending.

**Shakti:** November 17 SMS/email and Odia test results received. Final document-level review and Odia missed-warning assessment remain pending.

**Pratikshya:** Firebase ID-token request sent for supervised live backend authentication testing.

Final PPT, video and release meeting approval remain pending confirmation.

## 6. Android APK Release Limitation

The final demonstration uses `Drusti-AI-Temporary-Test.apk`.

This APK excludes the SMS notification listener.

Automatic SMS notification monitoring and system-level fraud alerts were not successfully demonstrated because blocked by Google Play Protect restrictions.

## 7. Outstanding Items

1. Live API verification using a valid Firebase ID token.
2. Confirmation of Render model build and runtime evidence.
3. Review of the suspicious Odia message classified as Low risk.
4. Final Shakti and Debashree technical evidence.
5. Final PPT, video and supporting document approval.
6. Final team release sign-off.

## 8. Technical Decision

**Backend regression and local API compatibility:** PASS

**Deployment health and unauthorized-access rejection:** PASS

**Complete production integration verification:** PENDING

**Release-candidate decision:** APPROVED WITH CAVEATS, subject to the outstanding checks above.

This is not unconditional approval of the full application or final hackathon submission.

**Reviewed by:** Srusti Swarupa Mohapatra  
**Final Release Coordinator:** Pratikshya Muduli
