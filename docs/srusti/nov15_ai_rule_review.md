# Drusti AI - November 15 AI Rule and URL Risk Review

**Name:** Srusti Swarupa Mohapatra  
**Role:** Backend & AI/ML Integration Lead  
**GitHub Branch:** `app-backend`  
**Date:** November 15, 2026  
**Project:** Drusti AI - Revised MVP

## 1. Review Objective

Review Shakti's November 15 conservative Odia scam-rule prototype and Debashree's D04-D07 URL false-positive review.

The objective is to establish safe technical integration boundaries, review available test evidence, identify limitations, and preserve the existing six-field FastAPI analysis response contract.

This is a technical policy review. It does not authorize immediate changes to production detector rules, scoring thresholds, or backend integration.

## 2. Shakti - Odia Scam Risk Analysis

**Feature owner:** Shakti Saranjana Pradhan  
**GitHub branch:** `ai-sh`  
**Reviewed commit:** `92b07c2`  
**Commit message:** `Nov 15: Add conservative Odia scam rules, synthetic cases and QA foundations`

### 2.1 Reviewed Files

- `ai/sms/odia_rules.py`
- `ai/sms/test_odia_rules.py`
- `docs/shakti/nov15_odia_review.md`
- `docs/shakti/nov15_english_regression.md`

### 2.2 Implemented Prototype

Shakti developed a separate conservative Odia scam-risk detection prototype.

The prototype provides explainable warning signals for:

| Signal | Description |
|---|---|
| `odia_otp_disclosure_request` | Apparent request to disclose an OTP or PIN |
| `odia_account_threat` | Account restriction language combined with urgency |
| `odia_threat_payment` | Threatening claim combined with a payment demand |
| `odia_job_advance_fee` | Job-related upfront payment demand |
| `odia_prize_fee` | Prize-related payment demand |
| `odia_courier_fee` | Parcel-related payment demand |

The prototype:

- Supports SMS and email sources.
- Uses Odia-script keyword and phrase combinations.
- Returns `high` when a supported explicit warning pattern is detected.
- Returns `unable_to_assess` when no supported high-confidence pattern is identified.
- Preserves the existing six-field analysis response structure.
- Does not modify the existing English SMS model.
- Does not claim that an unflagged message is safe.

### 2.3 Synthetic Odia Dataset

Shakti prepared 24 fictional Odia SMS/email examples.

| Category | Total | High Risk | Unable to Assess |
|---|---:|---:|---:|
| Suspected scam | 8 | 8 | 0 |
| Ordinary | 8 | 0 | 8 |
| Ambiguous | 8 | 0 | 8 |
| **Total** | **24** | **8** | **16** |

The dataset includes OTP disclosure, KYC threats, electricity disconnection, job scams, prize scams, courier-payment demands and digital-arrest scenarios.

The dataset structure was reported as verified, with 24 unique message IDs and no missing required fields.

**Important:** These are synthetic development examples, not independent held-out evaluation data. The results cannot be used to claim real-world Odia scam-detection accuracy.

### 2.4 Reported English SMS/Email Regression Evidence

Shakti's November 15 documentation reports:

| Test file | Result |
|---|---:|
| `ai/sms/test_text_detector.py` | 19 passed |
| `ai/sms/test_day3_regression.py` | 17 passed |
| `ai/sms/test_localization.py` | 1 passed |
| **Total** | **37 passed** |

The documented manual regression checks include:

- OTP safety advice without an incorrect OTP-request warning.
- Suspicious OTP disclosure requests.
- Ordinary electricity-maintenance notices.
- Electricity disconnection and payment threats.
- Normal email messages.
- Suspicious KYC threat emails.

These are Shakti's reported results. The tests were not independently rerun during this review.

### 2.5 Technical Observations

1. The Odia rules are conservative and provide explainable warning signals.
2. The prototype preserves the six-field API response structure.
3. Unsupported and ambiguous inputs are not automatically classified as safe.
4. The OTP safety-advice and electricity-maintenance examples help assess false-positive behavior.
5. The OTP prohibition check should be tested against multi-sentence messages containing both safety advice and a genuine OTP disclosure request.
6. Mixed Odia-English messages and alternative Odia spellings require additional evaluation.
7. The digital-arrest example currently triggers a general threat-and-payment indicator rather than a dedicated digital-arrest signal.
8. Fluent-Odia language review remains pending.
9. No independent real-world Odia fraud-detection evaluation has been established.
10. The existing English spam-model accuracy must not be presented as Odia scam-detection accuracy.

### 2.6 Review Decision

**Status: Conditionally accepted for further testing and backend integration preparation.**

The prototype is suitable for continued technical evaluation.

Before final backend integration approval:

- Complete fluent-Odia language review.
- Conduct independent or template-separated evaluation.
- Expand mixed-language and harmless-message regression tests.
- Review OTP-negation edge cases.
- Preserve existing English SMS/email behavior.
- Preserve the six-field API contract.
- Record actual test results and failures.

No production-readiness claim or unvalidated Odia accuracy claim is approved.

## 3. Debashree - URL Risk and False-Positive Review

**Feature owner:** Debashree Behera  
**GitHub branch:** `ai-de`  
**Reviewed commit:** `3c37de6`  
**Commit message:** `Nov 15: Add cross-channel fingerprint reference, lookalike tests and URL risk review`

### 3.1 Reviewed File

- `docs/debashree/nov15_url_risk_review.md`

The reviewed November 15 commit added cross-channel and lookalike reference implementations, associated tests and technical documentation.

It did not modify the existing production URL detector thresholds.

### 3.2 D04-D07 Review Decisions

| Case | Existing signal | Review decision | Reason |
|---|---|---|---|
| D04 | `credential_or_urgency_words` | Refine | Legitimate `/verify` paths can trigger unnecessary warnings |
| D05 | `credential_or_urgency_words` | Refine | Legitimate `/password` paths can trigger unnecessary warnings |
| D06 | `many_subdomains` | Keep with caution | Multiple subdomains do not independently establish fraud |
| D07 | `multiple_encoded_characters` | Refine | Ordinary percent-encoded paths may be legitimate |

### 3.3 Technical Assessment

**D04 - Credential or urgency wording in `/verify` paths**

A legitimate website may use `/verify` for account verification or normal application workflows.

Recommendation: Refine the warning policy and test legitimate and suspicious examples before changing risk scoring.

**D05 - Credential or urgency wording in `/password` paths**

A legitimate website may contain `/password` in password-management or account-recovery routes.

Recommendation: Avoid treating this path alone as proof of phishing. Require additional contextual indicators.

**D06 - Multiple subdomains**

Deeply nested subdomains can appear in both legitimate and suspicious URLs.

Recommendation: Retain the indicator cautiously, but do not interpret hostname depth alone as confirmed fraud. Test genuine subdomains and misleading hostname placement separately.

**D07 - Multiple encoded characters**

Percent encoding is commonly used in legitimate URLs.

Recommendation: Refine the warning policy to reduce unnecessary alerts on ordinary encoded paths while preserving detection of genuinely suspicious combinations.

### 3.4 Missed-Warning Review

Some suspicious-looking synthetic URLs may not trigger strong existing structural indicators.

Further review must:

- Record actual detector outputs.
- Identify which warning signals are absent.
- Distinguish suspicious appearance from verified malicious behavior.
- Avoid increasing risk scores without sufficient evidence.
- Preserve explainable limitations.

### 3.5 URL Risk Policy

The following principles apply:

- Ordinary path words are not proof of phishing.
- Percent encoding alone is not proof of fraud.
- Multiple subdomains alone are not proof of fraud.
- Lookalike comparisons must use approved reference domains.
- A domain mismatch alone does not establish impersonation.
- Low risk does not guarantee that a URL is safe.
- Warning signals must remain explainable.
- Existing scoring thresholds must remain unchanged until separately approved.

### 3.6 Review Decision

**Status: Proposed D04-D07 policy directions accepted for further regression-test development.**

The approved review directions are:

- D04: Refine.
- D05: Refine.
- D06: Keep with caution.
- D07: Refine.

No immediate scoring, threshold or production URL-rule changes are authorized.

Any future implementation must provide updated regression tests, expected classification changes, and a separate technical approval.

## 4. Cross-Feature API Compatibility

The existing analysis response must preserve exactly six fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

Supported risk levels remain:

- `low`
- `medium`
- `high`
- `unable_to_assess`

All new Odia, URL and lookalike warning signals must preserve the existing Flutter-facing response structure.

User-facing explanations must describe detected indicators without claiming verified fraud, verified website ownership or guaranteed safety.

## 5. Integration and Security Boundaries

The following requirements remain in effect:

1. Do not merge unreviewed team branches.
2. Do not modify the existing English SMS model without technical review.
3. Do not change URL scoring thresholds without approved regression evidence.
4. Do not retain unnecessary raw SMS or email content.
5. Do not introduce persistent cross-channel history without explicit consent and verified secure key storage.
6. Do not describe offline reference prototypes as fully integrated production features.
7. Do not claim real-world Odia detection accuracy from synthetic development examples.
8. Do not treat detector warnings as confirmed fraud.
9. Preserve the six-field response contract.
10. Verify backend and Flutter compatibility after approved integration.

## 6. Pending Actions and Responsibilities

### Shakti - Odia Risk Analysis

- Complete fluent-Odia language review.
- Prepare independent or template-separated evaluation.
- Test mixed Odia-English messages.
- Review OTP prohibition and negation edge cases.
- Expand harmless-message false-positive coverage.
- Provide final test evidence and integration handoff.

### Debashree - URL Analysis and XAI

- Prepare refined D04-D07 regression cases.
- Document expected classification changes before modifying rules.
- Continue synthetic missed-warning review.
- Maintain conservative lookalike-domain explanations.
- Preserve the existing six-field response contract.

### Srusti - Backend and AI/ML Integration

- Review updated Odia and URL test evidence.
- Approve detector behavior changes separately.
- Coordinate approved Odia integration into FastAPI.
- Review security and privacy boundaries.
- Run backend regression tests after integration.
- Verify Flutter API compatibility.
- Record final integration test evidence.

## 7. Final Review Outcome

**November 15 Work Block C: Technical policy review completed.**

### Completed

- Reviewed Shakti's November 15 Odia prototype and unit tests.
- Reviewed the 24-case synthetic Odia development results.
- Reviewed the reported 37 selected English SMS/email regression tests.
- Identified Odia language, evaluation and false-positive limitations.
- Reviewed Debashree's D04-D07 URL false-positive proposals.
- Accepted conservative URL review directions.
- Confirmed that existing URL thresholds remain unchanged.
- Preserved the existing six-field API response contract.
- Documented the remaining integration and security requirements.

### Pending

- Fluent-Odia language review.
- Independent Odia evaluation.
- Expanded mixed-language and false-positive testing.
- Refined D04-D07 regression evidence.
- Separate approval of any detector scoring changes.
- Approved FastAPI integration.
- Backend and Flutter regression verification.

### Final Technical Decisions

| Area | Decision |
|---|---|
| Odia rule prototype | Conditionally accepted for further testing |
| Odia real-world accuracy | Not established |
| English regression | 37 selected tests reported passed |
| D04 | Refine |
| D05 | Refine |
| D06 | Keep with caution |
| D07 | Refine |
| Six-field API contract | Preserve |
| URL scoring thresholds | No changes approved |
| Backend integration | Pending |
| Production readiness | Not yet established |

**Conclusion:** The reviewed Odia prototype and D04-D07 policy directions are suitable for continued development. Final integration approval requires additional language review, independent evaluation, regression testing, security verification and Flutter compatibility checks.

**Overall status: Work Block C technical review completed; implementation and final integration approval remain pending.**