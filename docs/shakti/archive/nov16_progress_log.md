# Drusti AI â€” Daily Development Progress Report

**Date:** November 16, 2026
**Name:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Developer and Odia Risk Analysis
**GitHub Branch:** `ai-sh`

## 1. Today's Assigned Tasks

1. Refine conservative Odia scam-detection rules and improve harmless-message protections.
2. Improve explainable warning signals, reasons, and safe-action recommendations.
3. Add specific detection for digital-arrest payment threats.
4. Prepare and evaluate a separate synthetic Odia test dataset.
5. Record TP, FP, TN, FN, and unable-to-assess outcomes.
6. Run Indian scam-theme SMS/Email regression tests.
7. Verify the existing six-field analysis response contract.
8. Prepare technical documentation and coordinate hackathon abstract development with the team.

## 2. Tasks Completed

### A. Odia Scam-Rule Refinement

1. Updated `ai/sms/odia_rules.py` with refined conservative Odia scam-detection logic.
2. Improved protection against false-positive warnings for OTP safety instructions and selected payment safety advice.
3. Added the specific `odia_digital_arrest_payment` warning signal.
4. Improved explainable reasons and safe-action recommendations for detected warning signals.
5. Preserved the existing six-field response structure:
   - `risk_level`
   - `scam_type`
   - `signals`
   - `reasons`
   - `safe_actions`
   - `limitations`
6. Created additional November 16 Odia regression tests.
7. Successfully verified **34 Odia unit tests**.
8. Manually verified four Odia scenarios: OTP request, OTP safety advice, electricity maintenance, and digital-arrest payment threat.

### B. Synthetic Odia Evaluation

1. Created `nov16_odia_holdout_cases.csv` containing 24 synthetic Odia SMS/Email examples.
2. Organized the dataset into:
   - 8 suspected-scam examples.
   - 8 ordinary examples.
   - 8 ambiguous examples.
3. Verified unique IDs, complete fields, and correct label distribution.
4. Created `nov16_odia_evaluation.py` to evaluate the dataset.
5. Verified zero overlap between the declared November 15 and November 16 template groups.
6. Generated `nov16_odia_qa_results.csv` containing case-level evaluation evidence.
7. Documented the findings in `nov16_odia_qa.md`.

**Actual Evaluation Results:**

| Metric | Result |
|---|---|
| Total synthetic evaluation cases | 24 |
| True Positives (TP) | 8 |
| False Positives (FP) | 0 |
| True Negatives (TN â€” binary no-high-alert definition) | 8 |
| False Negatives (FN) | 0 |
| Unable to Assess | 16 |
| High-Risk Results | 8 |
| Template-Group Overlap | 0 |

All eight labeled suspicious examples triggered high-risk warnings. The eight ordinary examples and eight ambiguous examples returned `unable_to_assess`.

These results are limited to synthetic evaluation data. The binary TN count does not indicate that the ordinary messages were verified safe.

### C. Indian SMS/Email Regression Testing

1. Created `test_nov16_indian_regression.py`.
2. Tested OTP disclosure requests against ordinary OTP safety instructions.
3. Tested electricity-disconnection payment threats against scheduled maintenance notices.
4. Verified selected bank-account and KYC threat detection scenarios.
5. Verified manually supplied email analysis.
6. Confirmed explainable warning signals and safe actions.
7. Verified compatibility with the existing six-field response contract.
8. Documented the findings in `nov16_indian_regression.md`.

**Verified Test Results:**

| Test File | Result |
|---|---|
| `test_nov16_indian_regression.py` | 11 passed |
| `test_text_detector.py` | 19 passed |
| `test_day3_regression.py` | 17 passed |
| `test_localization.py` | 1 passed |
| Odia unit tests (combined) | 34 passed |
| Complete `ai/sms/` test suite | **89 passed** |

**Final SMS-module result: 89 passed, 0 failed.**

The complete SMS-module suite includes the individual tests listed above; these counts are not additional independent totals.

### D. Code and Documentation

1. Updated the Odia-rule prototype.
2. Added November 16 Odia regression tests.
3. Added a synthetic evaluation script.
4. Added Indian SMS/Email regression tests.
5. Prepared the separate Odia evaluation dataset.
6. Generated case-level evaluation evidence.
7. Prepared Odia QA and Indian regression documentation.
8. Verified the intended November 16 working files before Git staging.

## 3. Bugs, Observations, and Limitations

1. Encountered and corrected an initial CSV header-formatting issue.
2. Encountered an Odia terminal-input encoding issue during manual inspection; verified the scenarios successfully using UTF-8 CSV input.
3. No test failures were observed in the completed 89-test SMS-module run.
4. No high-risk false positives or missed high-risk warnings were observed in the 16 binary-scored synthetic Odia evaluation examples.
5. The 16 `unable_to_assess` results do not establish message safety.
6. The synthetic dataset is small and requires fluent-Odia linguistic review.
7. No real-world Odia fraud-detection accuracy is claimed.
8. Backend integration remains subject to Srusti's technical review and approval.

## 5. Tasks Pending

1. Obtain Srusti's technical review and backend integration approval for the refined Odia prototype.
2. Complete fluent-Odia review and broader independent evaluation.
3. Complete or confirm private hackathon abstract coordination with Debashree and Srusti.
4. Verify the full-project test suite if not already completed.
5. Complete the November 16 GitHub commit and push.

## 6. Tomorrow's Tasks â€” November 17

- [ ] Recheck Odia risk detection and harmless-message protections.
- [ ] Review held-out evaluation findings and limitations.
- [ ] Rerun English SMS/Email regression tests.
- [ ] Prepare model and dataset evidence for Srusti.
- [ ] Coordinate final technical documentation and abstract review.

## 7. Conclusion

November 16 development focused on improving conservative Odia scam-risk detection, strengthening explainable warnings, evaluating separate synthetic Odia examples, and verifying existing SMS/Email compatibility.

The Odia evaluation covered 24 synthetic cases, with 8 true positives, 0 false positives, 8 binary true negatives, 0 false negatives, and 16 unable-to-assess results.

The complete SMS-module test suite successfully finished with **89 passed and 0 failed**.

The Odia prototype remains subject to linguistic validation and backend integration approval.

**Development and SMS-module testing status:** Complete