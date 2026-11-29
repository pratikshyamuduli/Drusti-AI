# Drusti AI â€” SMS Model Documentation

**Project:** Drusti AI
**Developer:** Shakti Saranjana Pradhan
**Role:** SMS and Email AI/ML Development
**GitHub Branch:** `ai-sh`
**Model Version:** `sms-baseline-v0.1`
**Documentation Period:** November 2026

---

## 1. Purpose

This document describes the English SMS classification baseline developed for Drusti AI. It records the dataset source, preparation process, model architecture, training configuration, evaluation results, inference behaviour, model artifact verification and known limitations.

The model provides an initial machine-learning component for the application's text-analysis workflow. It distinguishes between ordinary (`ham`) and unwanted (`spam`) English SMS messages.

**Important:** English spam classification is not equivalent to confirmed scam or financial-fraud detection. The model provides supporting indicators for an automated warning system; it does not independently establish whether a message is fraudulent or safe.

## 2. Dataset Information

| Field | Details |
|---|---|
| Dataset | SMS Spam Collection |
| Publisher | UCI Machine Learning Repository |
| Original creators | Tiago Almeida and JosÃ© Hidalgo |
| Language | English |
| Format | Tab-separated text |
| Original records | 5,572 |
| Original columns | `label`, `text` |
| Model task | English SMS ham/spam classification |
| Dataset version | `sms-baseline-v0.1` |

**Official dataset source:**
https://archive.ics.uci.edu/dataset/228/sms%2Bspam%2Bcollection

**Dataset DOI:**
https://doi.org/10.24432/C5CC84

**License:** Creative Commons Attribution 4.0 International (CC BY 4.0).

The dataset contains two labels:

- `ham (0)`: Ordinary or non-spam SMS messages.
- `spam (1)`: Unwanted or spam SMS messages.

The dataset was selected to develop an initial English SMS spam-classification baseline. It is not a dedicated Indian financial-fraud dataset.

## 3. Dataset Inspection and Preparation

The dataset was inspected using:

`ai/sms/inspect_dataset.py`

The original dataset contained 5,572 messages.

| Inspection Metric | Result |
|---|---:|
| Total messages | 5,572 |
| Ham messages | 4,825 |
| Spam messages | 747 |
| Missing labels | 0 |
| Missing text values | 0 |
| Exact duplicate message texts | 403 |

The initial dataset contained more ordinary messages than spam messages, making the class distribution imbalanced.

### 3.1 Data Cleaning

The training process reduced the dataset from 5,572 to 5,157 examples.

| Description | Count |
|---|---:|
| Original examples | 5,572 |
| Cleaned examples | 5,157 |
| Records removed | 415 |

The preparation process included:

1. Loading the dataset using pandas.
2. Removing invalid or empty messages.
3. Removing duplicate normalized messages.
4. Converting classification labels into numerical values.
5. Splitting the cleaned dataset into training and testing subsets.
6. Using stratified splitting to preserve class proportions.

The initial inspection identified 403 exact duplicate texts. The difference between those duplicates and the 415 records removed during cleaning has not been independently verified.

### 3.2 Training and Testing Split

The cleaned dataset was divided using an approximately 80:20 split.

| Partition | Examples |
|---|---:|
| Training set | 4,125 |
| Testing set | 1,032 |
| **Total** | **5,157** |

The split used a fixed random state of `42` and stratification.

## 4. Model Architecture

The baseline uses a text-vectorization and classification pipeline.

| Component | Implementation |
|---|---|
| Feature extraction | TF-IDF |
| N-gram range | Unigrams and bigrams |
| Text lowercasing | Enabled |
| Classification algorithm | Logistic Regression |
| Maximum iterations | 1,000 |
| Class balancing | Balanced class weights |
| Random state | 42 |
| Model version | `sms-baseline-v0.1` |

### 4.1 TF-IDF Vectorization

Term Frequencyâ€“Inverse Document Frequency (TF-IDF) converts message text into numerical features.

The vectorizer uses unigrams and bigrams, allowing the classifier to learn from individual words and two-word combinations.

### 4.2 Logistic Regression

Logistic Regression uses the extracted text features to classify a message into one of the two original dataset categories:

- Ham
- Spam

Balanced class weights are used during training to account for the difference in the number of ordinary and spam examples.

The trained classifier is saved as a pipeline so that the same text-processing and classification steps can be applied during prediction.

## 5. Model Training and Dependencies

**Training script:** `ai/sms/train_model.py`

**Training command:**

```powershell
python -m ai.sms.train_model
```

**Training dataset path:**

```text
data/raw/SMSSpamCollection
```

**Model output path:**

```text
ai/sms/sms_model.joblib
```

Previously recorded local dependency versions:

| Library | Version |
|---|---|
| Python | 3.12.10 |
| pandas | 3.1.1 |
| scikit-learn | 1.9.1 |
| joblib | 1.6.0 |

The model artifact is excluded from the public GitHub repository. It must be generated locally or transferred through an approved private method.

## 6. Model Evaluation Results

The model was evaluated on 1,032 held-out English SMS messages.

### 6.1 Overall Metrics

| Metric | Result |
|---|---:|
| Accuracy | 97.97% |
| Spam precision | 90% |
| Spam recall | 94% |
| Spam F1-score | 92% |
| Test messages | 1,032 |

### 6.2 Classification Report

| Class | Precision | Recall | F1-score | Support |
|---|---:|---:|---:|---:|
| Ham | 0.99 | 0.99 | 0.99 | 904 |
| Spam | 0.90 | 0.94 | 0.92 | 128 |
| Macro average | 0.95 | 0.96 | 0.95 | 1,032 |
| Weighted average | 0.98 | 0.98 | 0.98 | 1,032 |

### 6.3 Confusion Matrix

Class order: `ham`, `spam`.

```text
                 Predicted
                 Ham   Spam

Actual Ham       891    13
Actual Spam        8   120
```

Interpretation:

- 891 ordinary messages were correctly classified as ham.
- 120 spam messages were correctly classified as spam.
- 13 ordinary messages were incorrectly classified as spam.
- 8 spam messages were incorrectly classified as ham.

**Total correct predictions:** 1,011
**Total incorrect predictions:** 21

### 6.4 Interpretation and Scope

The reported 97.97% accuracy belongs only to the held-out English SMS spam-classification evaluation.

It must not be interpreted as:

- Accuracy on Indian financial-fraud messages.
- Accuracy on Odia messages.
- Accuracy of the complete Drusti AI application.
- A guarantee that every spam message or scam will be detected.

The model was not evaluated on a new independent dataset during the November 18 release verification.

## 7. Prediction and Text-Analysis Workflow

The trained model is used by the shared text-analysis implementation:

`ai/sms/text_detector.py`

The main function is:

```python
analyze_text(text, source, subject="")
```

It accepts SMS or manually submitted email text and returns a structured analysis.

The English text-analysis workflow combines the ML baseline with selected rule-based scam-warning indicators.

The supported rule categories include:

- OTP or PIN disclosure requests.
- KYC and account-restriction threats.
- Digital-arrest claims.
- Electricity-disconnection threats.
- Job-related advance fees.
- Courier payment demands.
- Prize-related fee demands.
- Suspicious urgency or pressure language.

These rules provide additional warning indicators and explanations. They do not constitute a separately trained machine-learning model.

### 7.1 Probability Threshold Behaviour

The English ML prediction is interpreted using the existing detector thresholds:

| Model probability | Baseline interpretation |
|---|---|
| 0.80 or above | Medium-risk indication |
| 0.35 or below | Low-risk indication |
| Between 0.35 and 0.80 | `unable_to_assess` |

These thresholds are warning-system decision thresholds. They are not formally calibrated probabilities of real-world fraud.

Stronger rule-based warning matches can take precedence over the baseline interpretation. Therefore, the final risk level is not determined by the ML probability alone.

No custom weighted-sum formula for combining the rule matches is claimed.

## 8. Model Artifact and Checksum Verification

**Model artifact:**

```text
ai/sms/sms_model.joblib
```

**Model version:** `sms-baseline-v0.1`

The previously verified local model artifact had the following SHA-256 checksum:

```text
D61C334672442D2DF6CF2074328988F922BFBDB9F145D31CD62364FE7CEDC37B
```

### 8.1 November 18 Verification

The following command was used:

```powershell
Get-FileHash ai/sms/sms_model.joblib -Algorithm SHA256
```

The observed checksum matched the recorded reference checksum.

**Verification result:** PASS â€” CHECKSUM MATCHED.

This confirms that the locally checked artifact matched the documented reference at that time. The model was not retrained or replaced during the November 18 verification.

### 8.2 Artifact Availability and Safety

The `.joblib` artifact is excluded from GitHub. Pulling the repository does not automatically provide the trained model file.

It must be regenerated using the documented training process or transferred through a trusted private method.

Only trusted model artifacts should be loaded because Joblib uses pickle-based deserialization.

## 9. Odia Detection: Separate Implementation

The English ML baseline is not an Odia-trained classifier.

The Odia analysis prototype is implemented separately in:

`ai/sms/odia_rules.py`

It uses conservative rule-based matching for selected Odia-script patterns involving:

- OTP and PIN disclosure.
- Account and KYC threats.
- Payment demands.
- Job-related advance fees.
- Prize-related fees.
- Courier or parcel payment requests.
- Digital-arrest payment threats.

The Odia prototype is not a separately trained Odia machine-learning model.

Its evaluation used a small set of team-created synthetic examples. Those results do not establish real-world Odia fraud-detection accuracy.

When the available rules cannot establish a supported warning, the prototype can return `unable_to_assess`. This does not mean that a message is safe.

Detailed Odia implementation and evaluation evidence should be maintained in the separate Odia detection documentation.

## 10. Response Contract

The text-analysis implementation returns six fields:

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

The response is designed to provide a warning level, detected indicators, understandable reasons, recommended actions and relevant limitations.

The explanations should correspond to actual detected indicators rather than unsupported assumptions.

## 11. Testing and Verification

The model and text-analysis implementation were tested through the SMS module's automated regression tests.

The November 18 records include:

| Test Suite | Result |
|---|---:|
| Indian SMS/Email regression | 11 passed |
| Text detector regression | 19 passed |
| Day 3 regression | 17 passed |
| Localization regression | 1 passed |
| Complete SMS module | 118 passed |

**Complete test command:**

```powershell
python -m pytest ai/sms/ -q
```

**Recorded November 18 result:** 118 passed, 0 failures.

The individual test-suite counts overlap with the complete module suite and must not be added together.

These results establish successful execution of the recorded local Python tests. They do not independently establish full Android application or deployed backend verification.

## 12. Known Limitations

1. The ML baseline was trained on English SMS spam data.
2. The training dataset is not specifically representative of Indian financial scams.
3. The classifier does not independently verify sender identity.
4. Rule-based warning patterns cover selected scenarios and may miss unfamiliar scam techniques.
5. False-positive and false-negative predictions remain possible.
6. A low-risk result does not guarantee that a message is safe.
7. `unable_to_assess` means that sufficient supported evidence was not established; it does not prove safety.
8. The ML probability thresholds have not been formally calibrated for real-world fraud detection.
9. Odia detection is a separate limited rule-based prototype, not an Odia-trained ML model.
10. Synthetic examples do not establish real-world fraud-detection accuracy.
11. Manual email analysis does not mean that Gmail or Outlook inboxes are automatically scanned.
12. Local Python test results do not independently verify automatic Android SMS monitoring or the complete deployed application.
13. Fluent-Odia linguistic approval and final backend integration approval require separate confirmation.

## 13. Supporting Files and Evidence

| File | Purpose |
|---|---|
| `ai/sms/inspect_dataset.py` | Dataset inspection |
| `ai/sms/train_model.py` | Model training |
| `ai/sms/text_detector.py` | Shared SMS/email text analysis |
| `ai/sms/sms_model.joblib` | Locally generated model artifact |
| `docs/shakti/dataset_notes.md` | Original dataset notes |
| `docs/shakti/baseline_report.txt` | Baseline evaluation report |
| `docs/shakti/final_sms_model_card.md` | Original model card |
| `docs/shakti/nov17_model_document_section.md` | Supporting technical section |
| `docs/shakti/nov18_model_release_addendum.md` | Model release verification |

The original files should remain available until the consolidated documentation has been reviewed and verified.

## 14. Final Status

| Component | Recorded Status |
|---|---|
| Dataset inspection and preparation | Completed |
| English SMS baseline training | Completed |
| Held-out English evaluation | Completed |
| Model artifact checksum verification | Passed on November 18 |
| Text-analysis regression testing | 118 tests passed on November 18 |
| Selected Indian scam-warning rules | Implemented and regression-tested |
| Odia rule-based prototype | Implemented separately |
| Real-world Indian fraud validation | Not established |
| Odia ML model training | Not implemented |
| Automatic Android SMS monitoring | Not end-to-end verified |

The English SMS baseline provides a machine-learning foundation for Drusti AI's text-warning workflow. Its results must remain clearly distinguished from the separate rule-based warning logic, Odia prototype and complete application capabilities.

**Final conclusion:** The recorded English SMS model training, held-out evaluation, artifact verification and local regression testing were completed. The model remains a limited English spam-classification baseline and must not be presented as a validated real-world fraud-detection model.