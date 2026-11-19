# Drusti AI - November 17 URL/XAI Evidence

**Owner:** Debashree Behera
**Branch:** `ai-de`
**Date:** November 17, 2026

## 1. Scope

This document covers URL lexical analysis, explainable URL signals, synthetic lookalike reference tests, QR/manual compatibility and cross-channel hostname matching references.

The URL detector does not fetch webpages.

## 2. Dataset Provenance

**Source:** UCI PhiUSIIL Phishing URL Dataset

**Official URL:**
https://archive.ics.uci.edu/dataset/967/phiusiil+phishing+url+dataset

**Dataset purpose:**
Research on phishing URL and website classification.

**Label documentation:**
Verify the label definitions against the dataset version actually used.

**Dataset attribution:**
Check official citation and license metadata before redistribution.

**Use in Drusti AI:**
Document which URL-only fields, if any, were used in experiments. Do not claim webpage features are available to the deployed parser.

## 3. Regression Evidence

**Previous November 16 result:**
221 passed in the full regression log.

**November 17 full regression:**
```text
232 passed in 0.40s
```

**November 17 cross-channel reference:**
```text
11 passed in 0.02s
```

**Evidence files:**
- `docs/debashree/nov17_test_results.txt`
- `docs/debashree/nov17_cross_channel_tests.txt`

These outputs confirm the reported test counts. They do not independently identify every tested scenario.

## 4. False-Positive Case Review

D04: `/verify` path
D05: `/password` path
D06: Deep subdomain
D07: Percent-encoded ordinary path

**Actual observations:**
Individual observed risk levels,