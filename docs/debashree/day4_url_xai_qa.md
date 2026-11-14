
# Drusti AI — Final URL/XAI QA Note

**Date:** November 14, 2026
**Owner:** Debashree Behera
**Branch:** `ai-de`
**Module:** Python URL detector, extraction and explainability

## 1. Scope

This review covers URL-only structural analysis,
SMS/email link extraction, claimed-sender comparison,
QR-decoded URL reuse, risk explanations and limitations.

This is an offline rules-based detector audit.
No suspicious website is opened or contacted.

## 2. Previous Verified Baseline

November 13 results:

- Full pytest suite: 124 passed
- QR compatibility: 24 passed
- Regression tests: 22 passed
- Combined Day 3 tests: 46 passed
- Synthetic URL evaluation: 20 cases

These results are historical test evidence,
not a claim of new November 14 verification.

## 3. Day 4 Audit Method

The Day 4 audit script is:

`python -m ai.url.evaluate_day4`

It contains 20 synthetic URL cases covering:

- Ordinary URL structures
- Ordinary URLs that may trigger heuristic warnings
- Suspicious-looking URL structures
- Invalid and unsupported URL inputs
- QR-decoded URL reuse
- Email link extraction and sender comparison

Case-level outputs are recorded in:

- `docs/debashree/day4_url_audit.csv`
- `docs/debashree/day4_url_audit.json`

The audit records observed risk levels,
actual signals, explanations, contract checks
and possible review flags.

## 4. Risk Thresholds

The existing URL detector uses these thresholds:

- 0 heuristic points: Low
- 1–2 heuristic points: Medium
- 3 or more heuristic points: High
- Invalid or unsupported URL: Unable to assess

These are rule-based concern levels.
They are not statistically calibrated
fraud probabilities.

## 5. False-Positive Review

Ordinary websites may legitimately contain:

- Verification and password-related paths
- Multiple subdomains
- Encoded URL characters
- Unusual hostname formatting

Consequently, an ordinary-looking URL
may trigger a Medium or High warning.

Any such finding is a candidate for human
review, not confirmed false-positive ground truth.

Risk threshold changes require Srusti's review.

## 6. Possible Missed Warnings

A suspicious-looking URL may lack
the lexical indicators currently checked.

A Low result means the detector did not observe
strong configured signals.

Low does not certify the destination as safe.

The detector does not perform:

- Live URL reputation checks
- DNS lookups
- Website content inspection
- Domain ownership authentication
- SSL certificate verification
- Browser malware inspection

## 7. Sender-Domain Comparison

When a pasted sender email address is supplied,
the module may compare it to a linked hostname.

A mismatch is an unverified clue.

A pasted sender address is not authenticated
using SPF, DKIM or DMARC.

Legitimate third-party links may also differ
from the sender's domain.

Missing or invalid sender information
must not produce an invented mismatch reason.

## 8. QR Scope

The QR workflow reuses `analyze_url()` for decoded
HTTP/HTTPS URL strings.

Non-URL QR content is not validated as a website.

The Python URL module does not implement
camera scanning or UPI recipient verification.

## 9. Explainability Rules

The detector returns observed signals and
plain-language reasons.

Every emitted reason must correspond to
a triggered rule or an actual comparison.

The detector must not claim:

- Verified fraud
- Guaranteed safety
- Confirmed bank impersonation
- Verified domain ownership
- Confirmed email spoofing

## 10. API Compatibility

The agreed response fields remain:

1. risk_level
2. scam_type
3. signals
4. reasons
5. safe_actions
6. limitations

The Day 4 evaluation is read-only with respect
to the existing detection module.

No FastAPI backend or public API contract
changes are required for this audit.

## 11. Feedback Handling

User-submitted incorrect-detection feedback
requires human review.

Feedback does not automatically change
rules, retrain models or establish ground truth.

Review outcomes must be coordinated with Srusti.

## 12. Release Recommendation

Freeze the existing URL/XAI rule engine
after successful regression and audit checks.

Fix only verified critical defects
with Srusti's approval.

Do not add new detection categories before
the November 14 code freeze.

## 13. Final Evidence

Full-suite command:

`python -m pytest -q --ignore=docs`

Full-suite log:

`docs/debashree/pytest_nov14.txt`

Day 4 case-level evidence:

`docs/debashree/day4_url_audit.csv`

`docs/debashree/day4_url_audit.json`

Previous Day 3 documentation:

`docs/debashree/day-3.md`
## 14. Observed Risk Levels

The 20-case synthetic URL audit produced the following results:

- Low: 5 cases
- Medium: 10 cases
- High: 1 case
- Unable to assess: 4 cases

Total cases reviewed: 20.

These results represent the observed heuristic classifications
of the synthetic test cases, not verified fraud probabilities.

## 15. Triggered Signals

The 20-case synthetic URL audit recorded the following
unique detection signals:

- credential_or_urgency_words
- many_subdomains
- multiple_encoded_characters
- ip_address_host
- userinfo_present
- repeated_hyphens
- punycode_hostname

Some cases contained no triggered signals.

These signals represent structural or lexical URL indicators.
Their presence does not independently establish that a URL
is fraudulent.

## 16. Invalid URL Handling

The audit included four invalid or unsupported URL cases
(D15–D18).

All four cases returned the risk level
`unable_to_assess`.

This confirms that these inputs were handled as
unable to assess rather than being assigned a
Low, Medium or High risk level.

## 17. Audit Conclusion

The November 14 synthetic URL quality audit covered
20 test cases involving ordinary URLs, suspicious-looking
URLs, invalid inputs and related URL analysis scenarios.

The observed risk distribution was:

- Low: 5 cases
- Medium: 10 cases
- High: 1 case
- Unable to assess: 4 cases

The audit recorded seven unique detection signals
and reviewed their explainability.

All four invalid or unsupported URL cases (D15–D18)
returned `unable_to_assess`.

Potential false positives and missed warnings must be
interpreted as review candidates rather than confirmed
detector defects without verified ground truth.

The existing six-field API contract remains unchanged.

The URL detector continues to provide heuristic,
structural analysis and does not guarantee that a URL
is safe or fraudulent.

The existing risk thresholds are retained following
Srusti's review. No threshold or backend integration
changes were made as part of this audit.