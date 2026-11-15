
# Nov 15 — Lookalike Domain Detection Lite

Owner: Debashree Behera
Branch: ai-de

## Objective
Prototype conservative comparisons between a URL
hostname and a supplied reference domain.

## Test Coverage
- Exact reference host
- Genuine subdomain
- Legitimate /verify path
- Legitimate /password path
- Misleading subdomain placement
- Similar-looking unmatched hostname
- Unrelated hostname
- Invalid URL
- Invalid reference domain

## Security Principles
- Curated reference domains require Srusti's approval.
- A mismatch is not proof of impersonation.
- Do not invent official website ownership.
- No DNS, network or webpage fetching.
- No automatic elevation of the existing URL risk.
- Preserve the existing six-field response contract.

## Current Scope
Offline prototype and synthetic reference tests only.

## Pending Integration
Srusti must approve:
- Curated domains
- Warning-signal policy
- Explanation wording
- How the new signal affects risk classification

## Test Evidence
Record the actual pytest count after execution.

## Known Limitations
The current prototype does not provide full
registrable-domain, public-suffix or Unicode
confusable-domain analysis.

It does not prove real-world website fraud.
