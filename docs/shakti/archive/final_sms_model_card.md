# Drusti AI â€” Final SMS/Email Model Card

**Date:** November 14, 2026
**Developer:** Shakti
**Role:** SMS/Email AI/ML Developer
**GitHub Branch:** `ai-sh`
**Model Version:** `sms-baseline-v0.1`

## 1. Model Overview

The Drusti AI SMS/Email detection module provides explainable scam-risk warnings for SMS messages and manually submitted email text.

The module combines a lightweight English SMS spam classification model with explainable rule-based scam indicators.

It identifies suspicious patterns involving OTP requests, KYC threats, digital arrest claims, electricity disconnection threats, payment demands, and urgency.

The module provides warnings and safe-action recommendations rather than definitive fraud judgments.

## 2. Model Architecture

**Text Vectorization:** TF-IDF with unigrams and bigrams
**Classification Algorithm:** Logistic Regression
**Class Balancing:** Balanced class weights
**Model Type:** Binary English SMS spam classifier
**Original Dataset Labels:** `ham`, `spam`

The rule-based detector complements the classifier by providing explainable warning indicators.

## 3. Dataset Information

**Dataset Name:** UCI SMS Spam Collection

**Official Source:** https://archive.ics.uci.edu/dataset/228/sms+spam+collection

**Dataset License:** CC BY 4.0

**Dataset Type:** English SMS messages labeled as legitimate (`ham`) or spam (`spam`).

The dataset is used for research and baseline model development. It is not an independently validated dataset of Indian financial scams.

## 4. Dataset Preparation

| Metric | Verified Result |
|---|---:|
| Cleaned examples | 5,157 |
| Training examples | 4,125 |
| Testing examples | 1,032 |

The dataset was divided into training and testing subsets using a fixed random seed of `42`.

## 5. Model Evaluation Results

**Evaluation Dataset:** Held-out English SMS spam test set

**Accuracy:** 0.9797 (97.97%)

### Classification Report

```text
              precision    recall  f1-score   support

         ham       0.99      0.99      0.99       904
        spam       0.90      0.94      0.92       128

    accuracy                           0.98      1032
   macro avg       0.95      0.96      0.95      1032
weighted avg       0.98      0.98      0.98      1032
```

### Confusion Matrix

Class order: `ham`, `spam`

```text
[[891  13]
 [  8 120]]
```

**Interpretation:**

- 891 legitimate messages correctly classified as ham.
- 13 legitimate messages incorrectly classified as spam.
- 8 spam messages incorrectly classified as ham.
- 120 spam messages correctly classified as spam.

These results evaluate the English SMS spam classifier, not the accuracy of the complete Drusti AI scam-detection system.

## 6. Reproducible Training

**Training Command:**

```powershell
python -m ai.sms.train_model
```

**Verified Local Dependency Versions:**

```text
pandas==3.1.1
scikit-learn==1.9.1
joblib==1.6.0
```

**Training Dataset Path:**

```text
data/raw/SMSSpamCollection
```

**Model Output Path:**

```text
ai/sms/sms_model.joblib
```

The model was successfully retrained locally using the existing training script.

Dependency versions are recorded to support reproducibility.

## 7. Model Artifact Verification

**Model Version:** `sms-baseline-v0.1`

**Previously Recorded Retrained Model SHA-256:**

```text
D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B
```

This checksum identifies the previously retrained local model artifact. It should be compared with the final local checksum before confirming artifact identity.

The trained `.joblib` file is excluded from the public GitHub repository.

## 8. Automated Testing

**Final November 14 SMS Module Test Result:**

```text
44 passed
```

**Test Command:**

```powershell
python -m pytest ai/sms/ -q
```

**Test Evidence File:**

```text
docs/shakti/evidence/nov14_sms_tests.txt
```

The tests verify the existing SMS detection functionality and regression scenarios, including false-positive handling.

The separate synthetic evaluation contains 15 scenarios. These scenarios evaluate expected detector behavior and should not be interpreted as real-world accuracy measurements.

## 9. Explainable Detection Features

The detector includes rule-based indicators for:

- OTP disclosure requests.
- KYC-related account threats.
- Digital arrest claims.
- Electricity disconnection threats.
- Job advance-fee scams.
- Courier payment demands.
- Prize-related fee demands.
- Urgency and pressure language.

The rules complement the ML classifier and provide human-readable explanations.

## 10. API Integration Contract

**Main Function:**

```python
analyze_text(text, source, subject="")
```

**Required Response Fields:**

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

**Supported Risk Levels:**

- `low`
- `medium`
- `high`
- `unable_to_assess`

The detector maintains compatibility with the existing six-field FastAPI analysis contract.

## 11. Deployment and Integration

**Backend Owner:** Srusti

**Backend Platform:** Render

**Backend URL:** https://drusti-ai-backend.onrender.com

**Analysis Endpoint:** `POST /api/analyze/text`

The team selected deployment-time model regeneration using the official UCI SMS Spam Collection dataset.

Actual model availability in the deployed environment and authenticated live API testing require separate confirmation from Srusti.

Firebase authentication is required for protected analysis requests.

## 12. Known Limitations and Failure Risks

1. The ML classifier is trained on English SMS spam data.
2. The training dataset is not representative of all Indian financial scams.
3. The model has not been independently validated for Odia-language scam classification.
4. Rule-based detection can produce false positives and false negatives.
5. A message classified as low risk is not guaranteed to be safe.
6. Synthetic test performance does not establish real-world fraud detection accuracy.
7. The module does not automatically access Gmail or Outlook inboxes.
8. QR decoding and URL analysis are handled by separate modules.
9. The detector provides risk warnings rather than legal or financial determinations.

## 13. Model Freeze and Handoff

The model is designated as the final local MVP baseline, subject to final integration approval.

No unnecessary retraining, threshold modifications, or new detection categories should be introduced after the final code freeze.

Any blocking issue discovered during integration should be documented and coordinated with Srusti before modifying the detector.

**Final Local SMS Module Test Status:** 44 passed.

**Final Handoff Status:** Local model and testing evidence prepared; deployed model and authenticated API verification remain subject to team confirmation.

---

**Prepared by:** Shakti
**Date:** November 14, 2026
**Project:** Drusti AI â€” Odisha AI Hackathon 2026