# Drusti AI â€” November 17 Daily Development Progress Log

**Date:** November 17, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`

## 1. Today's Assigned Tasks

1. Perform the final Odia scam-warning rule audit using previously evaluated synthetic examples.
2. Review suspicious, ordinary, ambiguous, unsupported and mixed-language Odia inputs.
3. Record confusion-matrix results, warning signals and uncertainty behavior.
4. Create November 17 Odia regression tests.
5. Rerun English SMS/Email and Indian scam-pattern regression tests.
6. Verify the saved English SMS model artifact and baseline documentation.
7. Prepare the SMS/Email and Odia model section for the supporting technical document.
8. Review and coordinate the hackathon abstract contribution with Debashree and Srusti.
9. Prepare November 17 QA evidence and development documentation.

## 2. Tasks Completed

### A. Odia Release Audit

1. Created `ai/sms/nov17_odia_release_audit.py`.
2. Re-evaluated 24 previously tested synthetic Odia examples.
3. Executed six additional diagnostic probes.
4. Generated `docs/shakti/nov17_odia_audit_results.csv`.
5. Reviewed suspicious, ordinary and ambiguous message outputs.
6. Verified conservative behavior for empty and English-only inputs.
7. Checked mixed-language suspicious and ordinary examples.
8. Verified that the Odia analysis function supports manually submitted email text.

**Actual Evaluation Results:**

| Metric | Result |
|---|---:|
| Repeated synthetic cases | 24 |
| Additional diagnostic probes | 6 |
| Total audit records | 30 |
| True Positives | 8 |
| False Positives | 0 |
| Binary True Negatives â€” no high alert | 8 |
| False Negatives | 0 |
| Unable-to-assess outputs in repeated cases | 16 |

The results are based on previously evaluated synthetic cases and do not establish independent real-world fraud-detection accuracy.

### B. Odia Regression Testing

Created `ai/sms/test_nov17_odia_release_audit.py` and verified the existing six-field response contract.

**November 17 Release-Audit Tests:**

`29 passed in 0.12s`

**Combined Odia Regression Tests:**

`63 passed in 0.14s`

**Failures:** 0

The tests confirmed expected response fields, supported risk levels, empty-input handling, invalid input rejection and selected conservative warning behavior.

### C. English SMS/Email Regression Testing

Reran the existing English SMS/Email and India-specific scam-pattern regression tests.

| Test Category | Actual Result |
|---|---|
| Indian SMS/Email regression | 11 passed |
| Text detector | 19 passed |
| Day 3 regression | 17 passed |
| Localization | 1 passed |
| Complete SMS-module suite | **118 passed** |

**Complete SMS-module result:**

`118 passed in 2.25s`

**Total failures:** 0

Reviewed selected OTP disclosure, ordinary OTP safety guidance, KYC threats, electricity-disconnection warnings, scheduled maintenance notices and manually submitted email scenarios.

No regression failures were observed in the completed tests.

### D. Model Artifact Verification

Verified the existing English SMS spam-classification model.

**Model Version:** `sms-baseline-v0.1`

**Model File:** `ai/sms/sms_model.joblib`

**SHA-256:**

`D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B`

**Result:** MATCHED the previously documented model checksum.

Reviewed:

- `docs/shakti/baseline_report.txt`
- `docs/shakti/final_sms_model_card.md`

Confirmed that the existing baseline report and model card were consistent with the recorded English SMS evaluation results.

No model retraining, threshold modification or replacement was required.

### E. Supporting Technical Documentation

Prepared the November 17 Odia QA and SMS/Email regression evidence.

Documentation includes:

1. Synthetic Odia evaluation results.
2. Confusion-matrix interpretation.
3. Diagnostic probe observations.
4. English SMS spam-model information.
5. Model artifact verification.
6. Six-field API response contract.
7. Explainable warning behavior.
8. Known limitations and responsible-use considerations.

The supporting model section is prepared for Srusti's technical review and integration documentation.

### F. Abstract and Team Coordination

Reviewed Debashree's November 17 URL/XAI abstract contribution on the `ai-de` branch.

The review covered:

- Python-based URL structural analysis.
- Conservative lookalike-domain checks.
- Cross-channel normalized-hostname matching.
- HMAC-SHA-256 reference fingerprinting.
- QR/manual URL compatibility.
- Android integration and privacy limitations.

No major corrections were identified in the reviewed Python-level claims.

Clarified that cross-channel reference logic and HMAC-SHA-256 examples must not be presented as fully integrated production features without additional verification.

Prepared the technical review response for Debashree and the SMS/Odia evidence handoff for Srusti.

Final backend/security review and hackathon abstract approval remain subject to team confirmation.

## 3. Bugs and Technical Limitations

**Observed automated test failures:** 0.

**Model checksum mismatch:** None.

**Unexpected high-risk warnings in the repeated ordinary Odia cases:** 0.

**Missed high-risk warnings in the repeated suspicious Odia cases:** 0.

Important limitations:

1. The Odia detector is rule-based, not an Odia-trained machine learning model.
2. Odia evaluation uses a small synthetic dataset.
3. The November 17 audit reused previously evaluated examples.
4. `unable_to_assess` does not mean a message is safe.
5. The English model's 97.97% held-out accuracy applies to English SMS spam classification, not general fraud detection.
6. Fluent-Odia linguistic review requires separate confirmation.
7. Backend and Android end-to-end integration require separate verification.
8. Automatic SMS notification monitoring and system-level fraud alerts must not be claimed as working features without a verified complete real-device flow.
