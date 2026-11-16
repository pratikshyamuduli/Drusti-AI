
# Nov 16 — QR and Manual URL XAI Verification

Owner: Debashree Behera
Branch: ai-de

## Objective
Verify the same Python URL detector can analyze
both QR-decoded and manually pasted URL strings.

## Test Coverage
- Ordinary URL
- Verification path
- Password path
- Deep subdomains
- Encoded path
- Numeric IP hostname
- IDN hostname
- Invalid URL
- Non-HTTP QR content
- Same-host and different-host comparison

## API Contract
Required fields:
1. risk_level
2. scam_type
3. signals
4. reasons
5. safe_actions
6. limitations

## Actual Test Results
Record actual pytest result after running tests.

## Evidence-Aware Behavior
- Only observed signals are reported.
- Reasons correspond to observed signals.
- Malformed/non-HTTP URLs are unable to assess.
- Low risk does not guarantee URL safety.
- QR content is never automatically opened.

## Integration Boundary
These tests exercise the Python detector only.

Real camera decoding, Firebase authentication,
backend routing and Flutter display require
Srusti and Pratikshya's integration verification.

## Demonstration Examples
https://example.com/help
https://example.com/verify
https://bank.example.attacker.example

## Known Limitations
No live website ownership or content verified.
No real Android camera test performed in this suite.
