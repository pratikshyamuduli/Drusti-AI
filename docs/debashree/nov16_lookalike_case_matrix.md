
# Nov 16 — Lookalike and D04-D07 Regression

Owner: Debashree Behera
Branch: ai-de
Date: November 16, 2026

## Purpose
Compare the existing URL detector with
the conservative lookalike reference.

## Reviewed Cases
D04: Legitimate-style /verify path
D05: Legitimate-style /password path
D06: Deeply nested subdomain
D07: Percent-encoded ordinary path

## Synthetic Lookalike Cases
L01-L10: Reference hosts, valid subdomains,
unmatched hosts, misleading domain placement
and malformed URL examples.

## Test Results
November 16 lookalike hardening:
14 passed.
Status: PASS.

## Findings
Record the actual existing risk and signals
for each case after running the test script.

Do not replace actual output with expected output.

## Policy
- Existing structural URL scores are unchanged.
- A reference-host match is not a safety guarantee.
- A domain mismatch is not automatic proof of fraud.
- Lookalike claims require an approved official entry.
- Unknown hosts should not trigger invented authority claims.

## Pending Approval
Srusti must approve:
1. Official-domain directory entries.
2. Lookalike warning policy.
3. Any new risk-scoring behavior.
4. Backend integration.

## Known Limits
The reference is not a complete Unicode
confusable-domain detector.

Public-suffix and registrable-domain parsing
require additional reviewed implementation.

No live suspicious sites were visited.
