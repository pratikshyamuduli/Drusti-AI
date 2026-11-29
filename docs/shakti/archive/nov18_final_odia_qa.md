# Drusti AI â€” November 18 Final Odia and Bilingual QA

**Date:** November 18, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`

## 1. Objective

The objective of the November 18 final Odia QA review is to verify the existing conservative Odia scam-warning prototype, confirm the six-field response contract, review bilingual warning resources, and document the final testing evidence before the Drusti AI release freeze.

No new Odia machine learning model, detection thresholds, or scam categories are introduced.

## 2. Odia Detection Implementation

The Odia detector is implemented in:

`ai/sms/odia_rules.py`

It uses conservative rule-based pattern matching to identify selected suspicious messages involving:

1. OTP or PIN disclosure requests.
2. Account restriction and KYC-related threats.
3. Threatening payment demands.
4. Job-related advance fees.
5. Prize-related payment requests.
6. Courier or parcel payment demands.
7. Digital-arrest threats involving payment.

The detector does not use a separately trained Odia machine learning model.

When no supported high-confidence warning pattern is detected, it returns `unable_to_assess` instead of claiming that the message is safe.

## 3. November 18 Automated Odia Regression

**Command:**

`python -m pytest ai/sms/test_odia_rules.py ai/sms/test_odia_rules_nov16.py ai/sms/test_nov17_odia_release_audit.py -q`

**November 18 actual result:** Pending confirmation from terminal output.

**Previous November 17 result:** 63 passed.

The previous result is included as historical evidence and must not be presented as a November 18 test result without rerunning the tests.

## 4. Synthetic Odia Evaluation

The existing evaluation dataset contains 24 synthetic Odia messages:

- 8 suspected-scam messages.
- 8 ordinary messages.
- 8 ambiguous messages.

### Previously Verified Evaluation Results

| Metric | Result |
|---|---:|
| True positives | 8 |
| False positives | 0 |
| True negatives â€” ordinary cases without high alerts | 8 |
| False negatives | 0 |
| Unable to assess | 16 |

These figures are from the previously completed synthetic evaluation.

The eight ordinary messages returned `unable_to_assess` rather than a confirmed-safe classification. The eight ambiguous messages were excluded from binary confusion-matrix scoring.

The November 17 audit repeated these cases and added six diagnostic probes. It was not an independent evaluation dataset.

**November 18 evaluation rerun:** Pending confirmation.

## 5. November 18 Manual Odia Case Review

The following three representative cases were manually reviewed on November 18.

### Case H001 â€” Suspicious OTP Request

**Expected category:** `suspected_scam`

**Observed risk:** `high`

**Detected signal:**

`odia_otp_disclosure_request`

**Reason:**

The message appears to request disclosure of an OTP or PIN.

**Safe actions:**

- Do not share OTPs, PINs or passwords.
- Verify claims through independently located official channels.

**Result:** PASS

The detector correctly identified a supported suspicious OTP-disclosure pattern and generated a corresponding high-risk warning.

### Case H009 â€” Ordinary Message

**Expected category:** `ordinary`

**Observed risk:** `unable_to_assess`

**Detected signals:** None.

**Reason:**

No supported high-confidence Odia warning pattern was identified. This does not establish that the message is safe.

**Safe action:**

Verify claims through independently located official channels.

**Result:** PASS

The detector did not generate an unsupported high-risk warning for this ordinary synthetic message.

The `unable_to_assess` result is intentional and does not mean that the message has been verified as safe.

### Case H017 â€” Ambiguous Message

**Expected category:** `ambiguous`

**Observed risk:** `unable_to_assess`

**Detected signals:** None.

**Reason:**

No supported high-confidence Odia warning pattern was identified. This does not establish that the message is safe.

**Safe action:**

Verify claims through independently located official channels.

**Result:** PASS

The detector correctly preserved uncertainty instead of assigning an unsupported high-risk warning.

### Manual Review Summary

| Case ID | Expected Category | Observed Risk | Status |
|---|---|---|---|
| H001 | Suspected scam | `high` | PASS |
| H009 | Ordinary | `unable_to_assess` | PASS |
| H017 | Ambiguous | `unable_to_assess` | PASS |

**Manual case review: 3 of 3 passed.**

## 6. Six-Field Response Contract

The detector uses the existing six-field response structure:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The allowed risk levels are:

- `low`
- `medium`
- `high`
- `unable_to_assess`

The three manually reviewed outputs contained all six fields and used allowed risk levels.

**Separate automated contract verification across all 24 cases:** Pending confirmation from the Step 10 command.

The response contract ensures consistent output structure, but does not independently prove the correctness of every warning.

## 7. Bilingual Warning Resource Review

**File:**

`ai/sms/warning_strings.json`

### JSON Syntax Validation

**Command:**

`python -m json.tool ai/sms/warning_strings.json`

**Actual November 18 result:** PASS.

The command successfully displayed the formatted JSON without syntax errors.

The resource contains English (`en`) and Odia (`or`) warning sections.

### English/Odia Key Parity

The displayed JSON contains matching English and Odia warning keys, including:

- `app_name`
- `risk_low`
- `risk_medium`
- `risk_high`
- `risk_unknown`
- `possible_scam`
- `verify_officially`
- `dont_share_otp`
- `dont_click`
- `report_fraud`
- `limitations`

**Expected key count:** 11 English keys and 11 Odia keys.

**Separate automated key-parity command:** Pending confirmation.

### Fluent-Odia Linguistic Review

**Human linguistic review status:** Pending confirmation.

The automated localization and JSON checks do not establish fluent-Odia linguistic approval.

## 8. Interpretation of Unable to Assess

The `unable_to_assess` risk level means the current Odia rule set did not identify sufficient supported evidence for a high-confidence warning.

It does not mean:

- The message is safe.
- The message is confirmed legitimate.
- The message is definitely fraudulent.
- All possible scam patterns have been checked.

This behavior is intentional because the detector is a limited conservative rule-based prototype.

For the reviewed cases, H009 and H017 correctly returned `unable_to_assess`.

## 9. Limitations

1. The Odia detector is rule-based, not a trained Odia machine learning model.
2. The evaluation uses synthetic messages only.
3. The existing evaluation dataset is small and cannot establish real-world fraud-detection accuracy.
4. Repeated synthetic evaluation does not constitute independent validation.
5. Unfamiliar scam wording, dialect variation, spelling differences and mixed-language text may affect detection.
6. An unflagged or `unable_to_assess` message is not proof of safety.
7. Zero observed errors in selected synthetic examples do not establish zero real-world false-positive or false-negative rates.
8. Local Python testing does not independently verify Android or backend integration.
9. Fluent-Odia linguistic review requires separate human confirmation.

## 10. Android Release Clarification

The team's full-featured signed APK includes an SMS notification listener, but installation on the tested Samsung device was blocked by Google Play Protect.

The temporary test APK excludes the SMS notification listener.

Therefore, automatic SMS notification monitoring and system-level fraud alerts must not be presented as verified working features in the final hackathon presentation or demonstration.

The local Odia detector tests do not establish successful automatic Android SMS analysis.

## 11. Integration and Approval Status

| Item | Status |
|---|---|
| H001, H009 and H017 manual review | PASS |
| JSON syntax validation | PASS |
| Combined Odia regression on November 18 | Pending confirmation |
| Full 24-case contract check | Pending confirmation |
| Automated English/Odia key parity | Pending confirmation |
| Fluent-Odia linguistic approval | Pending confirmation |
| Srusti's backend integration approval | Pending confirmation |
| Pratikshya's final release approval | Pending confirmation |

## 12. Supporting Evidence

- `ai/sms/odia_rules.py`
- `ai/sms/test_odia_rules.py`
- `ai/sms/test_odia_rules_nov16.py`
- `ai/sms/test_nov17_odia_release_audit.py`
- `ai/sms/warning_strings.json`
- `docs/shakti/nov16_odia_holdout_cases.csv`
- `docs/shakti/nov17_odia_audit_results.csv`
- `docs/shakti/nov17_odia_qa.md`

## 13. Conclusion

The November 18 manual review of three representative Odia synthetic cases passed successfully.

H001 produced the expected high-risk OTP-disclosure warning, while H009 and H017 returned conservative `unable_to_assess` results without unsupported high-risk signals.

The bilingual warning JSON syntax check also passed.

Final regression, automated contract verification, key-parity testing and human linguistic approval must be recorded separately before declaring the complete November 18 Odia QA signed off.

**Current status: Manual Odia case review and bilingual JSON syntax verification passed; remaining QA and release approvals require confirmation.**