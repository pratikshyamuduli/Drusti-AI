# Drusti AI â€” November 16 Indian SMS/Email Regression Review

**Date:** November 16, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`

## 1. Objective

Verify that the existing English SMS/Email detector continues to recognize selected Indian scam patterns while avoiding incorrect scam-rule warnings on ordinary messages.

The regression review focuses on OTP disclosure requests, OTP safety advice, electricity-disconnection threats, scheduled electricity maintenance, KYC/account threats, email compatibility, explainable warning signals, and preservation of the existing six-field response contract.

## 2. Automated Test Results

| Test File | Result | Status |
|---|---|---|
| `test_nov16_indian_regression.py` | 11 passed | PASS |
| `test_text_detector.py` | 19 passed | PASS |
| `test_day3_regression.py` | 17 passed | PASS |
| `test_localization.py` | 1 passed | PASS |
| Complete `ai/sms/` test suite | 89 passed | PASS |

**Final SMS-module result: 89 passed, 0 failed.**

All reported test commands completed successfully.

The complete SMS-module result includes the individual test files listed above and other existing tests. These counts must not be added together as independent test totals.

## 3. Regression Scenarios Verified

### 3.1 OTP Disclosure and Safety Advice

- Verified detection of selected OTP disclosure requests.
- Confirmed that ordinary instructions not to share OTPs do not trigger the `otp_request` signal in the tested examples.
- Confirmed that suspicious OTP requests trigger the expected warning signal.
- Verified that detected warning indicators include explanations and recommended safe actions.

**Result:** PASS.

### 3.2 Electricity Threats and Maintenance Notices

- Verified detection of selected electricity-disconnection payment threats.
- Confirmed that routine maintenance notices do not trigger the `electricity_disconnection_threat` signal in the tested examples.
- Preserved the distinction between ordinary electricity-service information and suspicious payment pressure.

**Result:** PASS.

### 3.3 Bank/KYC Threat Detection

- Verified detection of selected bank-account restriction and KYC-related threats.
- Confirmed that suspicious examples trigger the expected `kyc_account_threat` signal.
- Verified compatibility with the existing SMS analysis pathway.

**Result:** PASS.

### 3.4 Email Compatibility

- Verified that ordinary manually supplied email content can be analyzed.
- Verified suspicious KYC email analysis.
- Confirmed that the email pathway preserves the required six-field response structure.

**Result:** PASS.

### 3.5 Explainability and API Contract

The tests confirmed that the detector continues to return the following six fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The tested suspicious examples retained relevant warning signals, explanations, safe actions, and limitations.

**Result:** PASS.

## 4. False-Positive and Missed-Warning Review

**Confirmed test failures:** None.

**False-positive observations:** No incorrect targeted OTP or electricity warning signals were observed in the tested ordinary examples.

**Missed-warning observations:** No missed expected signals were observed in the tested suspicious regression examples.

**Important qualification:** These findings apply only to the tested cases. They do not establish zero false positives or zero missed scams in real-world use.

The English spam baseline may independently assign a risk level to a message. Overall risk and individual scam-rule signals must be interpreted separately.

## 5. Existing Model and Integration Protection

- No English model retraining was required for this regression review.
- The tests used the existing SMS/Email analysis interface.
- No backend integration changes were required to execute the tests.
- No API contract changes were required.
- Any future detector or threshold modifications must be coordinated with Srusti.

## 6. Limitations

1. The regression dataset consists of selected examples rather than representative real-world fraud messages.
2. The English spam model was trained on English spam data and is not independently validated for all Indian fraud patterns.
3. Passing regression tests does not establish real-world scam-detection accuracy.
4. A low-risk or unable-to-assess response does not guarantee that a message is safe.
5. Email testing covers manually supplied content and does not imply automatic inbox access.
6. Odia-rule evaluation is documented separately in `nov16_odia_qa.md`.
7. Full frontend/backend integration requires separate verification by the responsible team members.

## 7. Conclusion

The November 16 Indian SMS/Email regression review completed successfully.

All 11 new Indian regression tests passed. The existing detector, Day 3 regression, and localization tests also passed.

The complete SMS-module test suite finished with **89 passed and 0 failed**.

The tested OTP, electricity, KYC, email, explainability, and six-field response behaviors remained compatible with the existing implementation.

**Final Status:** PASS â€” Regression testing completed. Backend integration review remains subject to Srusti's approval.