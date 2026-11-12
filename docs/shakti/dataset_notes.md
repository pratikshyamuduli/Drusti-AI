# SMS Dataset Notes — Drusti AI

**Project:** Drusti AI  
**Developer:** Shakti  
**Role:** AI/ML — SMS and Email Scam Detection  
**Development Date:** November 11, 2026  
**GitHub Branch:** `ai-sh`  
**Model Version:** `sms-baseline-v0.1`

---

## 1. Objective

The objective of this task is to prepare and inspect the SMS dataset, train a baseline machine learning classifier, evaluate its performance, and document its sources, limitations, and responsible use.

The SMS classification model is intended to provide an initial technical foundation for Drusti AI's scam-detection features.

The current model distinguishes between ordinary (`ham`) and unwanted (`spam`) SMS messages.

**Important:** Spam classification is not equivalent to confirmed scam or fraud detection.

## 2. Dataset Information

| Field | Details |
|---|---|
| Dataset Name | SMS Spam Collection |
| Publisher | UCI Machine Learning Repository |
| Original Dataset Creators | Tiago Almeida and José Hidalgo |
| Dataset Source | https://archive.ics.uci.edu/dataset/228/sms%2Bspam%2Bcollection |
| DOI | https://doi.org/10.24432/C5CC84 |
| Dataset Language | English |
| Dataset Format | Tab-separated text |
| Local Dataset Path | `data/raw/SMSSpamCollection` |
| Dataset Columns | `label`, `text` |
| Dataset Purpose | English SMS spam-classification baseline |

The dataset was downloaded from the UCI Machine Learning Repository and stored locally.

The raw dataset is excluded from GitHub using `.gitignore`.

## 3. Dataset Inspection Results

**Inspection Script:** `ai/sms/inspect_dataset.py`

**Command Executed:**

`python ai/sms/inspect_dataset.py`

### Results

| Inspection Metric | Actual Result |
|---|---:|
| Total SMS messages | 5,572 |
| Ham messages | 4,825 |
| Spam messages | 747 |
| Missing label values | 0 |
| Missing text values | 0 |
| Duplicate message texts | 403 |
| Total columns | 2 |

**Dataset Shape:** `(5572, 2)`

**Column Names:**
- `label`
- `text`

### Label Definitions

- **ham (0):** Ordinary or non-spam SMS messages.
- **spam (1):** Unwanted or spam SMS messages.

### Class Distribution

| Category | Messages | Percentage |
|---|---:|---:|
| Ham | 4,825 | 86.6% |
| Spam | 747 | 13.4% |
| **Total** | **5,572** | **100%** |

The dataset is imbalanced because ordinary messages significantly outnumber spam messages.

## 4. Data Cleaning and Preparation

The training script cleaned the dataset before model training.

**Original Examples:** 5,572  
**Cleaned Examples:** 5,157  
**Records Removed During Cleaning:** 415

The initial inspection identified 403 exact duplicate message texts.

The difference between the 403 exact duplicates and 415 removed records has not been independently verified. Additional normalized duplicates or other cleaning conditions may account for it.

### Data Preparation Approach

The training pipeline includes:

1. Loading the dataset using pandas.
2. Removing invalid or empty messages.
3. Removing duplicate normalized messages.
4. Converting classification labels into numerical values.
5. Splitting the cleaned dataset into training and testing sets.
6. Using stratified splitting to preserve class proportions.

### Training and Testing Split

| Dataset Partition | Examples |
|---|---:|
| Training | 4,125 |
| Testing | 1,032 |
| **Total** | **5,157** |

**Training Percentage:** Approximately 80%  
**Testing Percentage:** Approximately 20%

## 5. Baseline Machine Learning Model

**Model Version:** `sms-baseline-v0.1`

**Training Script:** `ai/sms/train_model.py`

**Machine Learning Approach:**
- TF-IDF vectorization
- Logistic Regression classification

**Libraries:**
- Python 3.12.10
- pandas
- scikit-learn
- joblib
- pytest

### Model Training

The model was trained using the cleaned SMS dataset.

TF-IDF converts SMS message text into numerical features.

Logistic Regression uses these features to classify messages as ham or spam.

The trained model was saved for future predictions.

**Saved Model File:**

`ai/sms/sms_model.joblib`

**Saved Evaluation Report:**

`docs/shakti/baseline_report.txt`

The model artifact is excluded from GitHub using `.gitignore`.

## 6. Model Evaluation Results

The model was evaluated on 1,032 held-out test messages.

### Overall Performance

| Metric | Result |
|---|---:|
| Accuracy | 97.97% |
| Spam Precision | 90% |
| Spam Recall | 94% |
| Spam F1-Score | 92% |
| Test Messages | 1,032 |

### Classification Report

| Class | Precision | Recall | F1-Score | Support |
|---|---:|---:|---:|---:|
| Ham | 0.99 | 0.99 | 0.99 | 904 |
| Spam | 0.90 | 0.94 | 0.92 | 128 |
| Macro Average | 0.95 | 0.96 | 0.95 | 1,032 |
| Weighted Average | 0.98 | 0.98 | 0.98 | 1,032 |

**Overall Accuracy:** `0.9797`

### Confusion Matrix

| Actual / Predicted | Ham | Spam |
|---|---:|---:|
| Actual Ham | 891 | 13 |
| Actual Spam | 8 | 120 |

### Interpretation

- 891 ordinary messages were correctly classified as ham.
- 120 spam messages were correctly classified as spam.
- 13 ordinary messages were incorrectly flagged as spam.
- 8 spam messages were incorrectly classified as ham.

**Total Correct Predictions:** 1,011  
**Total Incorrect Predictions:** 21

These are preliminary results for the English SMS spam baseline. They do not establish equivalent performance on Indian fraud messages, Odia messages, or unseen real-world scam scenarios.

## 7. Dataset Licensing and Attribution

**Dataset:** SMS Spam Collection

**Creators:** Tiago Almeida and José Hidalgo

**Publisher:** UCI Machine Learning Repository

**Recommended Dataset Citation:**

Almeida, T. & Hidalgo, J. (2011). *SMS Spam Collection* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5CC84

**License:** Creative Commons Attribution 4.0 International (CC BY 4.0)

**License URL:** https://creativecommons.org/licenses/by/4.0/

The dataset can be shared and adapted under the license conditions, including appropriate attribution.

The project must retain dataset attribution when using or distributing material derived from the dataset.

## 8. Supporting Research Sources

The project uses additional authoritative resources to understand phishing patterns, cybercrime warnings, and reporting procedures.

These resources are used as guidance, not as labeled SMS training datasets.

### S1 — UCI SMS Spam Collection

**URL:** https://archive.ics.uci.edu/dataset/228/sms%2Bspam%2Bcollection

**Purpose:** Baseline SMS classification model training.

### S2 — Federal Trade Commission (FTC)

**Resource:** How To Recognize and Avoid Phishing Scams

**URL:** https://consumer.ftc.gov/articles/how-recognize-avoid-phishing-scams

**Purpose:** Reference for impersonation, suspicious links, urgency, and sensitive-information requests.

**Limitation:** General phishing guidance; not an Indian labeled SMS dataset.

### S3 — CERT-In

**Resource:** Digital Safety Compass Handbook

**URL:** https://www.cert-in.org.in/PDF/CSH_Booklet25.pdf

**Purpose:** Reference for cyber-safety practices, phishing awareness, and suspicious online activity.

**Limitation:** Guidance material; not a labeled SMS dataset.

### S4 — Team-Created Synthetic SMS Examples

**File:** `data/synthetic_sms_examples.csv`

**Purpose:** Support testing and development of India-relevant scam patterns.

**Limitation:** Invented examples are not verified real-world fraud reports.

### S5 — National Cyber Crime Reporting Portal

**URL:** https://cybercrime.gov.in/

**Purpose:** Reference for official Indian cybercrime reporting procedures and safety guidance.

**Limitation:** Reporting resource; not a downloadable labeled scam SMS dataset.

The complete source register is maintained at:

`data/source_register.csv`

External source reuse rights must be checked separately before copying or redistributing substantial source content.

## 9. Synthetic Scam Examples

**File:** `data/synthetic_sms_examples.csv`

The project includes team-created synthetic SMS examples for initial scam-pattern testing.

The examples are intended to represent India-relevant situations such as:

- Fake bank KYC requests
- OTP theft attempts
- Prize and reward fraud
- Courier-related scams
- Electricity bill threats
- Digital arrest impersonation
- Fake job offers

These examples are synthetic and should not be represented as genuine victim reports.

### Synthetic Dataset Tests

**Test File:** `ai/sms/test_synthetic_data.py`

**Results:**
- File existence test: PASSED
- Required columns test: PASSED
- Valid labels test: PASSED
- Non-empty messages test: PASSED

**Total:** 4 tests passed.

## 10. English and Odia Localization

**Localization File:** `ai/sms/warning_strings.json`

**Languages:**
- English (`en`)
- Odia (`or`)

The localization resource contains warning messages intended for understandable scam-risk communication.

**Localization Test File:** `ai/sms/test_localization.py`

**Automated Test Result:** 1 passed.

**Human Translation Review:** Pending.

The automated test verifies only the conditions implemented in the localization test. It does not establish that every Odia translation is natural, accurate, or appropriate for users.

## 11. Complete SMS Module Testing

**Command Executed:**

`python -m pytest ai/sms/ -v`

**Python Version:** 3.12.10  
**pytest Version:** 9.2.0  
**Execution Time:** 2.23 seconds

### Test Results

| Component | Tests Passed | Tests Failed |
|---|---:|---:|
| SMS Model | 3 | 0 |
| Synthetic SMS Dataset | 4 | 0 |
| English/Odia Localization | 1 | 0 |
| **Total** | **8** | **0** |

**Final Automated Test Result: 8 PASSED**

All eight discovered SMS module tests completed successfully.

These tests confirm the implemented technical checks. They do not constitute end-to-end backend integration testing or independent real-world fraud-detection validation.

## 12. Responsible AI and Data Safety

The following principles are followed:

1. No personal SMS messages were collected from users.
2. Raw training data is kept outside the Git repository.
3. Synthetic examples are identified as invented data.
4. Spam classification is not presented as proof of fraud.
5. Low-risk predictions do not guarantee safety.
6. The English baseline model is not claimed to have validated Odia performance.
7. Model predictions should be accompanied by understandable reasons and safe actions.
8. User messages should not be stored unnecessarily.
9. Only trusted locally generated joblib model files should be loaded.

## 13. Known Limitations

1. The original training dataset contains primarily English SMS messages.
2. The dataset is not specifically collected from Odisha.
3. The dataset is imbalanced.
4. The model may incorrectly classify some ordinary messages as spam.
5. The model may miss some spam messages.
6. The classifier does not verify sender identity.
7. The model does not independently confirm whether a message is fraudulent.
8. Synthetic Indian scam examples are not independently validated fraud reports.
9. Odia-language detection accuracy has not been measured.
10. Odia warning translations still require human review.
11. Backend integration and end-to-end application testing remain pending.

## 14. Day 1 Task Completion Summary

**Completed:**
- [x] Installed Python and AI/ML dependencies.
- [x] Configured the `ai-sh` GitHub branch.
- [x] Downloaded the UCI SMS Spam Collection dataset.
- [x] Inspected dataset records and labels.
- [x] Created the dataset source register.
- [x] Documented dataset characteristics.
- [x] Cleaned the dataset for model training.
- [x] Trained the SMS classification baseline.
- [x] Evaluated model performance.
- [x] Saved the trained model and evaluation report.
- [x] Created an SMS prediction script.
- [x] Prepared synthetic Indian scam examples.
- [x] Created English/Odia warning resources.
- [x] Passed all 8 SMS module automated tests.
- [x] Prepared dataset licensing and attribution documentation.

**Pending:**
- [ ] Complete fluent Odia translation review.
- [ ] Confirm all external source register entries and access dates.
- [ ] Integrate the AI classifier with Srusti's FastAPI backend.
- [ ] Validate performance on more representative Indian scam examples.
- [ ] Confirm final GitHub documentation commit and push.

## 15. Next Development Tasks — November 12

1. Develop a reusable `analyze_text()` function.
2. Combine baseline SMS classification with India-specific scam-pattern signals.
3. Prepare understandable explanations and recommended safe actions.
4. Coordinate response fields with Srusti's FastAPI backend.
5. Ensure the backend can load the approved model artifact.
6. Add tests for invalid input and edge cases.
7. Test AI/backend integration.
8. Document remaining model limitations.

## 16. Final Status

**Dataset Inspection:** Completed

**SMS Model Training:** Completed

**Model Evaluation:** Completed

**Synthetic Dataset Preparation:** Completed

**Localization Automated Testing:** Passed

**Complete SMS Module Tests:** 8/8 passed

**Model Accuracy:** 97.97% on the held-out English SMS test set
