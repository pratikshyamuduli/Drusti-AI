
# Drusti AI - November 17 URL/XAI Evidence

Owner: Debashree Behera
Branch: ai-de
Date: November 17, 2026

## 1. Scope

This document covers URL lexical analysis,
explainable URL signals, synthetic lookalike
reference tests, QR/manual compatibility and
cross-channel hostname matching references.

The URL detector does not fetch webpages.

## 2. Dataset Provenance

Source: UCI PhiUSIIL Phishing URL Dataset
Official URL:
https://archive.ics.uci.edu/dataset/967/phiusiil+phishing+url+dataset

Dataset purpose:
Research on phishing URL and website classification.

Label documentation:
Verify the label definitions against the
dataset version actually used.

Dataset attribution:
Check official citation and license metadata
before redistribution.

Use in Drusti AI:
Document which URL-only fields, if any, were
used in experiments. Do not claim webpage
features are available to the deployed parser.

## 3. Regression Evidence

Previous November 16 result:
221 passed in the full regression log.

November 17 full regression:
[Enter actual pytest result]

November 17 cross-channel reference:
[Enter actual pytest result]

## 4. False-Positive Case Review

D04: /verify path
D05: /password path
D06: Deep subdomain
D07: Percent-encoded ordinary path

Actual observations:
[Enter observed risk/signals/reasons]

Threshold changes:
None without Srusti's approval.

## 5. Lookalike Reference

Reference module:
ai/url/lookalike_reference.py

Synthetic reference:
bank.example

Tested behavior:
- Exact reference host
- Subdomain of reference
- Misleading reference-name placement
- Unrelated hostname
- Malformed URL

Limitations:
- Not complete visual similarity detection
- Not complete Unicode confusable detection
- Official domains require provenance approval
- Registrable-domain/public-suffix handling
  requires additional review

## 6. Cross-Channel Reference

Reference module:
ai/url/cross_channel_reference.py

Supported reference operations:
- Hostname normalization
- Exact-host equality
- HMAC-SHA-256 digest comparison

Privacy requirements:
- Explicit user consent
- Device-specific secure secret
- No raw SMS retention by default
- Opt-out and clear-history controls
- Secure Android key management

Physical Android verification:
[PASS / FAIL / BLOCKED / NOT TESTED]

## 7. XAI Limitations

The detector identifies observed URL
structure and other explicitly implemented
signals.

A low-risk result is not a guarantee of safety.

A hostname match does not prove that two
messages belong to one criminal campaign.

An unapproved or unknown domain cannot
be declared fraudulent solely because it is
absent from a curated directory.

## 8. Evidence Files

- docs/debashree/day4_url_audit.csv
- docs/debashree/day4_url_xai_qa.md
- docs/debashree/nov16_lookalike_case_matrix.md
- docs/debashree/nov17_test_results.txt
- docs/debashree/nov17_cross_channel_matrix.md

## 9. Pending Review

- D04-D07 policy approval
- Official-domain directory approval
- Lookalike risk integration approval
- Android secure-key implementation approval
- Cross-channel UI and clear-history proof
- Final six-field backend compatibility

## 10. Handoff

Reviewer: Srusti Swarupa Mohapatra
Final status: Pending November 17 evidence
and integration review.
