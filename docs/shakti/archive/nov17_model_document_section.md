# Drusti AI â€” SMS/Email and Odia Detection: Supporting Technical Section

**Prepared by:** Shakti Saranjana Pradhan
**Date:** November 17, 2026
**Branch:** `ai-sh`

## 1. Detection Architecture

Drusti AI combines an English SMS spam-classification baseline with explainable Indian scam-pattern rules and a separate conservative Odia-script rule prototype.

For SMS and manually pasted email text, the English analysis module identifies applicable warning signals and returns an interpretable risk assessment.

The Odia prototype uses selected Odia-script phrases and combinations for warnings involving OTP disclosure, account threats, payment demands, employment fees, prize fees, courier payments and digital-arrest threats.

Odia risk assessment is conservative. When the limited rule set cannot establish a supported warning, it returns `unable_to_assess` rather than asserting that the message is safe.

Backend integration of the Odia prototype requires Srusti's technical approval.

## 2. English SMS Model and Dataset

**Dataset:** UCI SMS Spam Collection.

**Dataset task:** English ham-versus-spam classification.

**Baseline methodology:** TF-IDF text vectorization with Logistic Regression.

**Model artifact:** `ai/sms/sms_model.joblib`.

**Previously documented held-out English spam accuracy:** 97.97%.

The baseline was evaluated on an English SMS spam-classification task. This metric must not be interpreted as verified fraud-detection accuracy, Odia classification accuracy, or Odisha-specific performance.

Further precision, recall, F1, and confusion-matrix details are maintained in the existing model card and baseline report.

## 3. Indian Scam-Pattern Analysis

The text rules recognize selected patterns such as:

- OTP and PIN disclosure requests.
- KYC-related account threats.
- Electricity-disconnection payment threats.
- Digital-arrest claims.
- Job advance-fee requests.
- Courier payment demands.
- Prize-related fees.
- Suspicious urgency language.

The system preserves observed evidence as warning signals and human-readable reasons.

Ordinary OTP safety guidance and scheduled electricity-maintenance notices are included in regression tests to reduce specific false-positive patterns.

## 4. Odia Prototype and Synthetic Dataset

The Odia detector is a separate conservative rule-based prototype.

The team created 24 synthetic Odia development cases on November 15 and 24 separately templated synthetic evaluation cases on November 16.

The November 16 evaluation contained:

- 8 suspected-scam cases.
- 8 ordinary cases.
- 8 ambiguous cases.

Actual November 16 results:

| Measure | Result |
|---|---|
| True positives | 8 |
| False positives | 0 |
| Binary true negatives â€” no high alert | 8 |
| False negatives | 0 |
| Unable to assess | 16 |

These results describe only the selected fictional cases.

The eight ordinary cases were counted as binary no-high-alert outcomes even though the detector returned `unable_to_assess`. Therefore, they were not confirmed safe.

The ambiguous cases were excluded from binary scoring.

The November 17 audit rechecks the same previously evaluated examples and adds diagnostic input probes; it is not an independent new evaluation sample.

## 5. Explainability and Response Contract

The text and Odia detection modules preserve the six-field analysis response:

- `risk_level`
- `scam_type`
- `signals`
- `reasons`
- `safe_actions`
- `limitations`

Reasons must correspond to actual detected signals.

Risk levels represent concern, not proven fraud or calibrated real-world fraud probabilities.

When relevant, users should verify claims through independently located official institutions rather than links or contact details supplied inside a suspicious message.

## 6. Data Provenance and Privacy

The English spam model uses the documented UCI SMS dataset.

India-specific and Odia scam examples used for rule development and demonstration are team-created synthetic materials.

The team must not collect or publish real personal SMS, OTPs, account details or email contents to improve these demonstration datasets.

The detector does not require automatic access to a user's complete SMS inbox or personal email inbox.

Automatic Android SMS detection, where available, is limited to eligible readable notifications and requires the relevant permission and working device implementation.

## 7. Technical Limitations

1. English spam classification is not equivalent to validated scam detection.
2. Odia risk rules have been tested on small synthetic datasets only.
3. Some Odia phrasing, dialect variation, spelling variation and mixed-language messages may be unsupported.
4. Zero observed synthetic false positives does not establish a zero real-world false-positive rate.
5. Returning `unable_to_assess` does not prove a message is harmless.
6. The test datasets may share scam themes even when declared template groups differ.
7. Fluent-Odia linguistic review must be separately confirmed.
8. Actual Android/Flutter and authenticated API behavior must be verified by the relevant owners.
9. No automatic private email inbox scanning or WhatsApp monitoring is claimed.

## 8. Reproducibility

The SMS and Odia automated test files are maintained under `ai/sms/`.

Main regression command:

`python -m pytest ai/sms/ -q`

Odia audit command:

`python -m ai.sms.nov17_odia_release_audit`

The actual November 17 counts and model SHA-256 should be copied from `nov17_odia_qa.md` and `nov17_sms_email_regression.md` after testing.

## 9. Review and Approval

Shakti provides the model, dataset, risk-rule and limitation evidence.

Srusti reviews technical accuracy and backend compatibility.

Pratikshya gives final approval for the submission presentation and supporting material.

No unreviewed model change, false accuracy claim or unsupported Odia capability should be included in the final release description.