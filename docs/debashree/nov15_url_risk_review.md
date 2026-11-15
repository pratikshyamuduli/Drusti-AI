
# Nov 15 — URL Risk and False-Positive Review

Owner: Debashree Behera
Branch: ai-de
Date: November 15, 2026

## Baseline
Previous 20-case audit completed on November 14.
Previous full suite: 124 passing tests.

## Review decisions

| Case | Observed signal | Proposed action | Reason |
|---|---|---|---|
| D04 | credential_or_urgency_words | Refine | /verify can be legitimate |
| D05 | credential_or_urgency_words | Refine | /password can be legitimate |
| D06 | many_subdomains | Keep with caution | Deep nesting is not proof of fraud |
| D07 | multiple_encoded_characters | Refine | Ordinary encoded paths can be legitimate |

These are proposed decisions, pending Srusti's approval.

## Missed-Warning Review
Review synthetic examples that do not trigger strong
existing structural indicators.

Record actual output separately.
Do not infer verified fraud from suspicious appearance.

## Security and Explainability
- No live suspicious URLs visited.
- No rule or threshold changes made during review.
- Existing six-field API contract remains unchanged.
- Warning signals are indicators, not proof of fraud.
- Low risk does not guarantee safety.

## Approval Required
Srusti must review and approve any proposed
threshold, signal-policy or scoring changes.
