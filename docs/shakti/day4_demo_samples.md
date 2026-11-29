# Drusti AI â€” Day 4 SMS/Email Demo Samples

**Date:** November 14, 2026
**Developer:** Shakti
**Branch:** `ai-sh`

## 1. Purpose

Prepare safe, synthetic SMS and email examples for the Drusti AI hackathon demonstration.

These examples illustrate explainable scam-risk warnings, ordinary-message handling, email subject analysis, and language limitations.

All examples are fictional. No private user messages, real OTPs, or personal credentials are included.

## 2. Demo Scenarios

### Scenario 1 â€” Ordinary Appointment SMS

**Source:** SMS

**Message:**

Your appointment is at 10 AM tomorrow.

**Purpose:** Demonstrate how the detector handles an ordinary notification.

**Expected behavior:** No configured high-severity scam rule should match. The final risk level depends on the available ML model output.

**Demo explanation:** An ordinary-looking message should not automatically be treated as fraudulent.

### Scenario 2 â€” Suspicious OTP Request

**Source:** SMS

**Message:**

Please share your OTP immediately.

**Expected rule signal:** `otp_request`

**Expected risk:** High

**Expected scam category:** `credential_theft`

**Demo explanation:** The message asks the recipient to disclose an OTP. Drusti AI highlights the warning sign and recommends not sharing sensitive credentials.

### Scenario 3 â€” Fake KYC Warning

**Source:** SMS

**Message:**

KYC incomplete. Your account will be blocked.

**Expected rule signal:** `kyc_account_threat`

**Expected risk:** High

**Expected scam category:** `bank_impersonation`

**Demo explanation:** The message combines a KYC claim with a threat of account restriction.

### Scenario 4 â€” Digital Arrest Impersonation

**Source:** SMS

**Message:**

You are under digital arrest. Contact us.

**Expected rule signal:** `digital_arrest_claim`

**Expected risk:** High

**Expected scam category:** `authority_impersonation`

**Demo explanation:** Drusti AI identifies the suspicious digital-arrest claim and advises independent verification.

### Scenario 5 â€” Electricity Disconnection Threat

**Source:** SMS

**Message:**

Electricity will be disconnected tonight.

**Expected rule signal:** `electricity_disconnection_threat`

**Expected risk:** High

**Expected scam category:** `utility_impersonation`

**Demo explanation:** The detector highlights the electricity disconnection threat as a warning sign.

### Scenario 6 â€” Email Subject Warning

**Source:** Email

**Subject:**

You are under digital arrest

**Email body:**

Contact our office immediately.

**Expected rule signal:** `digital_arrest_claim`

**Expected risk:** High

**Expected scam category:** `authority_impersonation`

**Demo explanation:** The detector evaluates the submitted email subject together with the body and can identify warning signs in the subject.

### Scenario 7 â€” Odia Message

**Source:** SMS

**Message:**

à¬†à¬ªà¬£à¬™à­à¬• à¬–à¬¾à¬¤à¬¾ à¬¯à¬¾à¬žà­à¬š à¬•à¬°à¬¨à­à¬¤à­

**Purpose:** Demonstrate responsible handling of Odia-language input.

**Expected behavior:** The English ML model is not applied to Odia text.

**Demo explanation:** Drusti AI supports English/Odia warning-message translations, but the English SMS classifier has not been validated for Odia scam detection.

## 3. Demo Execution

**Command:**

`python -m ai.sms.demo_text_detector`

The script displays the scenario name and JSON response for each example.

Review the actual output before recording the final demonstration.

## 4. What to Show During the Demo

For each selected example, explain:

1. The submitted message or email.
2. The reported risk level.
3. The triggered warning signal.
4. The explanation provided.
5. The recommended safe actions.
6. The limitations of the result.

## 5. Recommended Demo Selection

For the three-minute video, prioritize:

- Ordinary appointment SMS
- Suspicious OTP request
- Fake KYC warning
- Email subject warning

Use digital arrest and electricity examples as alternatives if time permits.

Show the Odia warning interface only after the frontend display has been verified.

## 6. Responsible Demonstration Rules

- Use synthetic examples only.
- Do not show real OTPs or private messages.
- Do not claim that every scam can be detected.
- Do not claim that a low-risk message is guaranteed safe.
- Do not present the English SMS test accuracy as real-world fraud-detection accuracy.
- Do not claim automatic email inbox access.
- Do not claim QR scanning or backend deployment is verified without successful integration evidence.

**Status:** Demo sample content prepared; final screen recording and integration confirmation remain team responsibilities.

**Prepared by:** Shakti