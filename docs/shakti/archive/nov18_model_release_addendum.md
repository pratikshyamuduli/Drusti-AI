# Drusti AI â€” November 18 Model Release Addendum

**Date:** November 18, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`
**Model Version:** `sms-baseline-v0.1`

## 1. Purpose

This document records the final model verification, regression testing, limitations, and release-readiness status of the SMS/Email and Odia analysis components of Drusti AI.

The November 18 work focused on validating the existing implementation before the final project release freeze.

No new model training, retraining, model replacement, or unapproved detection-rule changes were performed.

## 2. English SMS Classification Model

The existing English SMS classification model uses the following technologies:

| Component | Description |
|---|---|
| Model version | `sms-baseline-v0.1` |
| Dataset | UCI SMS Spam Collection |
| Feature extraction | TF-IDF |
| Classification algorithm | Logistic Regression |
| Model artifact | `ai/sms/sms_model.joblib` |
| Primary task | English SMS ham/spam classification |

The model classifies English SMS text using features learned from the training dataset.

The classification output supports the project's broader explainable warning workflow.

The trained model is not a dedicated financial fraud-detection model.

## 3. Previously Documented Model Evaluation

The original model evaluation used the following dataset split:

| Description | Count |
|---|---:|
| Cleaned examples | 5,157 |
| Training examples | 4,125 |
| Testing examples | 1,032 |

### Historical Evaluation Metrics

| Metric | Result |
|---|---:|
| Accuracy | 97.97% |
| Spam precision | 90% |
| Spam recall | 94% |
| Spam F1-score | 92% |

### Confusion Matrix

| Actual / Predicted | Ham | Spam |
|---|---:|---:|
| Ham | 891 | 13 |
| Spam | 8 | 120 |

These results describe the previously completed held-out English SMS spam-classification evaluation.

The 97.97% accuracy must not be represented as real-world financial fraud-detection accuracy, Odia scam-detection accuracy, or accuracy on Indian scam messages generally.

The model was not retrained or evaluated on a new independent dataset on November 18.

## 4. November 18 Model Artifact Verification

The existing trained model artifact was verified using SHA-256.

**Command:**

`Get-FileHash ai/sms/sms_model.joblib -Algorithm SHA256`

### Expected SHA-256

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

### November 18 Result

**Observed SHA-256:**

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

**Verification status:** PASS â€” CHECKSUM MATCHED

The local model artifact matched the previously documented reference checksum.

This confirms that the verified artifact remained unchanged relative to that reference.

No model retraining or replacement was necessary.

The local `.joblib` artifact is not included in the public GitHub repository.

## 5. November 18 Automated Regression Results

The existing SMS/Email regression tests were rerun on November 18.

| Test Suite | Result | Status |
|---|---|---|
| Indian SMS/Email regression | 11 passed | PASS |
| Text detector regression | 19 passed | PASS |
| Day 3 regression | 17 passed | PASS |
| Localization regression | 1 passed | PASS |
| Complete SMS module | 118 passed | PASS |

**Complete test command:**

`python -m pytest ai/sms/ -q`

**November 18 result:** 118 passed.

**Failures:** 0.

The complete SMS-module suite includes individual regression tests, so these counts must not be added together.

The tests confirmed that the existing detector behavior remained stable for the covered local Python test scenarios.

Passing these tests does not establish that the entire Android application or backend integration is fully verified.

## 6. India-Specific Scam Warning Rules

The existing detector includes selected India-specific scam-warning scenarios.

These include:

1. Suspicious OTP or PIN disclosure requests.
2. KYC and bank-account restriction threats.
3. Electricity-disconnection threats.
4. Other supported suspicious payment or urgency patterns.
5. Selected legitimate messages that should not trigger unsupported warnings.

The November 18 regression review included false-positive protections for ordinary OTP safety advice and scheduled electricity-maintenance notices.

**Result:** PASS â€” Existing regression tests completed without failures.

The warning rules are intended to identify supported indicators of possible scams.

They do not prove that every flagged message is fraudulent or that every unflagged message is safe.

## 7. Odia Scam Warning Prototype

The Odia analysis component is implemented in:

`ai/sms/odia_rules.py`

It uses conservative rule-based pattern matching.

It is not a separately trained Odia machine learning model.

### Supported Warning Categories

The existing rules cover selected suspicious patterns involving:

- OTP or PIN disclosure.
- Account and KYC threats.
- Threatening payment demands.
- Job-related advance fees.
- Prize-related fees.
- Courier or parcel payment requests.
- Digital-arrest threats involving payment.

### Synthetic Evaluation Evidence

The existing Odia holdout dataset contains 24 synthetic cases:

| Category | Number of Cases |
|---|---:|
| Suspected scam | 8 |
| Ordinary | 8 |
| Ambiguous | 8 |
| Total | 24 |

The previously recorded evaluation identified all eight selected suspected-scam examples without high-risk warnings on the eight ordinary examples.

The ordinary and ambiguous examples returned `unable_to_assess`.

The evaluation is limited to synthetic examples and does not establish real-world Odia fraud-detection accuracy.

### November 18 Representative Manual Review

| Case | Expected Behavior | Observed Risk | Result |
|---|---|---|---|
| H001 | Suspicious OTP request | `high` | PASS |
| H009 | Ordinary message; no unsupported high warning | `unable_to_assess` | PASS |
| H017 | Ambiguous message; conservative uncertainty | `unable_to_assess` | PASS |

The detector correctly preserved uncertainty when no supported high-confidence warning indicator was identified.

## 8. Meaning of Unable to Assess

The `unable_to_assess` result indicates that the current detector could not establish a supported warning classification from the available evidence.

It does not mean:

- The message is safe.
- The message is definitely fraudulent.
- The message has been independently verified.
- The detector supports every possible scam pattern.

This behavior is intentional.

The limited Odia rule-based prototype avoids making unsupported safety claims.

## 9. Explainable AI Response Contract

The existing analysis response uses six fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

Supported risk-level values are:

- `low`
- `medium`
- `high`
- `unable_to_assess`

The detector provides warning indicators, explanations, recommended safe actions, and limitations.

Explanations must correspond to detected warning indicators rather than unsupported assumptions.

The system is a warning assistant and not a definitive fraud-verification authority.

## 10. Bilingual Warning Resources

The bilingual warning resource is maintained in:

`ai/sms/warning_strings.json`

It includes English (`en`) and Odia (`or`) warning strings.

### November 18 Verification

- JSON syntax validation: PASS.
- English and Odia sections: Present.
- Matching warning keys: Confirmed in the displayed JSON.
- Automated localization regression: 1 passed.
- Fluent-Odia human linguistic approval: Requires separate confirmation.

Automated tests cannot replace fluent-Odia language review.

## 11. Android APK and SMS Notification Limitations

The team currently has two Android APK versions.

### Full-Featured Signed APK

The full-featured signed APK contains the Android SMS notification listener.

Installation on the tested Samsung phone was blocked by Google Play Protect.

During emulator testing, Google Messages redacted SMS notification content.

Therefore, the complete automatic SMS fraud-warning flow was not successfully verified end to end.

### Temporary Test APK

The temporary test APK excludes the Android SMS notification listener.

The team reported successful testing of Firebase authentication, navigation, QR scanning, QR analysis, and consent handling on the Samsung device.

### Final Release Decision

Automatic SMS notification monitoring and system-level fraud alerts must not be presented as verified working features in the final hackathon PPT or three-minute demonstration.

The successful local Python SMS/Email regression results do not establish working automatic Android SMS monitoring.

## 12. Model and System Limitations

The following limitations must be preserved in the final project documentation:

1. The English SMS model was trained for ham/spam classification, not general financial fraud detection.
2. The historical English model accuracy does not represent real-world scam-detection accuracy.
3. India-specific warning rules cover selected known patterns only.
4. The Odia detector is a limited rule-based prototype, not a trained Odia ML model.
5. Odia evaluation uses synthetic examples rather than independently collected real-world fraud data.
6. Unfamiliar wording, spelling variations, mixed-language messages, and new scam techniques may not be detected.
7. False-positive and false-negative warnings remain possible.
8. An unflagged or `unable_to_assess` result does not guarantee safety.
9. Manual email analysis does not establish automatic email inbox monitoring.
10. Local Python testing does not independently verify Android or backend integration.
11. Automatic SMS notification monitoring remains unverified for the final demonstration.
12. Fluent-Odia language approval and final integration approval must be confirmed separately.

## 13. Release Freeze and Integration Status

The November 18 work focused on final verification and documentation rather than introducing new features.

| Item | Status |
|---|---|
| English SMS regression | PASS |
| India-specific scam-rule regression | PASS |
| Complete SMS-module regression | PASS â€” 118 tests |
| Model checksum verification | PASS â€” MATCH |
| Representative Odia manual review | PASS |
| Bilingual JSON syntax | PASS |
| Model retraining | Not performed |
| Unapproved rule or threshold changes | None reported |
| Fluent-Odia linguistic approval | Pending separate confirmation |
| Srusti's backend integration approval | Pending separate confirmation |
| Pratikshya's final Android release approval | Pending separate confirmation |
| Automatic SMS notification monitoring | Not end-to-end verified |

The local SMS/Email model verification is complete.

Final application release approval remains the responsibility of the relevant team members.

## 14. Supporting Documentation

The following files contain the related technical evidence:

- `docs/shakti/baseline_report.txt`
- `docs/shakti/final_sms_model_card.md`
- `docs/shakti/nov17_sms_email_regression.md`
- `docs/shakti/nov17_odia_qa.md`
- `docs/shakti/nov18_final_odia_qa.md`
- `docs/shakti/nov18_final_sms_email_regression.md`
- `ai/sms/odia_rules.py`
- `ai/sms/warning_strings.json`

## 15. Final Conclusion

The November 18 model verification and SMS/Email regression work was completed successfully.

All 118 tests in the complete SMS-module suite passed, and the saved English SMS model checksum matched the previously documented reference.

The existing Indian scam-warning rules, English text detector, localization tests, and conservative Odia warning prototype remained compatible with the tested implementation.

No model retraining, artifact replacement, or unapproved detection-rule changes were required.

The results support the stability of the existing local Python implementation within the tested scenarios.

The project must continue to distinguish verified local AI functionality from unverified Android SMS notification monitoring and pending integration approvals.

**Final Status: Local SMS/Email model verification and regression completed successfully. Final Android and backend release approvals remain separate dependencies.**