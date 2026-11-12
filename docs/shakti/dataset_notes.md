# SMS Dataset Notes

**Project:** Drusti AI  
**Developer:** Shakti Saranjana Pradhan  
**Date:** November 11, 2026  
**Branch:** `ai-sh`

## 1. Dataset Information

- **Dataset Name:** UCI SMS Spam Collection
- **Source:** UCI Machine Learning Repository
- **Dataset URL:** https://archive.ics.uci.edu/dataset/228/sms%2Bspam%2Bcollection
- **Language:** English
- **Total Messages Loaded:** 5,572
- **Ham Messages:** 4,825
- **Spam Messages:** 747
- **Missing Labels:** 0
- **Missing Text Values:** 0
- **Duplicate Text Messages:** 403
- **Column Names:** `label`, `text`

## 2. Label Definitions

- **ham:** Ordinary or non-spam SMS messages.
- **spam:** Unwanted or spam SMS messages.

The dataset contains two classification categories: `ham` and `spam`.

Spam does not necessarily mean confirmed fraud.

## 3. Dataset Distribution

| Category | Number of Messages | Percentage |
|---|---:|---:|
| Ham | 4,825 | 86.6% |
| Spam | 747 | 13.4% |
| **Total** | **5,572** | **100%** |

The dataset is imbalanced because ordinary messages significantly outnumber spam messages.

## 4. Dataset Inspection Results

The `inspect_dataset.py` script executed successfully.

**Dataset Shape:** `(5572, 2)`

**Missing Values:**
- `label`: 0
- `text`: 0

**Duplicate Messages:** 403

**Columns:**
- `label`
- `text`

The dataset was successfully loaded using pandas.

## 5. Planned Data Preparation

The following preprocessing steps will be performed during model training:

1. Remove empty or invalid SMS messages.
2. Remove duplicate normalized messages.
3. Convert the classification labels:
   - `ham` → `0`
   - `spam` → `1`
4. Split the cleaned dataset:
   - 80% training data
   - 20% testing data
5. Preserve class proportions using stratified splitting.

**Status:** Dataset inspection completed. Model training and preprocessing are pending.

## 6. Responsible Data Usage

- No private SMS messages were collected from users.
- The dataset is being used for an initial English SMS spam-classification baseline.
- Spam classification does not establish confirmed fraud.
- The dataset cannot establish Odia-language detection accuracy.
- The original