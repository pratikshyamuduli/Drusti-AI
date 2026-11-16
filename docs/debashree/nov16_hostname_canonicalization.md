
# Nov 16 — Hostname Canonicalization Decisions

Owner: Debashree Behera
Branch: ai-de
Date: November 16, 2026

## Scope
Offline hostname normalization and deterministic
HMAC-SHA-256 reference tests.

## Canonicalization Decisions

| Area | Reference Policy |
|---|---|
| Scheme | Only HTTP/HTTPS URL inputs |
| Case | Hostname lowercase |
| Port | Valid port does not change hostname identity |
| Trailing dot | One ordinary trailing dot normalized |
| IDN | Convert to ASCII IDNA representation |
| Path | Ignored for hostname fingerprint identity |
| Query | Ignored for hostname fingerprint identity |
| Subdomain | Different full hostname means different match |
| Userinfo | Rejected in matching reference |
| Malformed URL | No fingerprint |
| Public suffix | Not stripped or independently validated |
| HMAC | HMAC-SHA-256 over UTF-8 normalized hostname |

## Test Evidence
Record the actual November 16 test results.

## Security Requirements
- A random per-device secret is required.
- Production secret must be OS-protected.
- Consent is required before saving match history.
- No raw SMS or email body retention.
- Clear-history and opt-out are required.
- Current Python reference does not implement secure
  storage or user consent.

## Known Parser Review
Multiple trailing dots require policy review.

The reference does not yet implement a maintained
Public Suffix List solution.

Do not claim two hosts are the same merely because
they share a public suffix.

## Integration Boundary
No changes to production scoring thresholds,
FastAPI routes or the existing six-field response.

## Reviewer
Srusti — approval pending.
