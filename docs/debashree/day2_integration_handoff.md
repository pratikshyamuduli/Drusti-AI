
# Drusti AI - Debashree Day 2 Integration Handoff

**Date:** November 12, 2026
**Owner:** Debashree Behera
**Branch:** `ai-de`

## 1. Purpose

Provide offline, explainable URL analysis for:

- Manually pasted URLs
- URLs extracted from SMS text
- URLs extracted from pasted emails
- URLs decoded from QR content by the mobile team

QR decoding itself is outside this module.

## 2. Existing URL detector

File:

`ai/url/url_detector.py`

Function:

`analyze_url(url)`

This function preserves the agreed six-field API response:

- `risk_level`
- `scam_type`
- `signals`
- `reasons`
- `safe_actions`
- `limitations`

The result is based on structural URL indicators.

## 3. URL extraction

File:

`ai/url/link_extractor.py`

Function:

`extract_urls(text)`

This returns candidate HTTP/HTTPS links found in supplied text.

It trims common surrounding punctuation and removes exact duplicate URLs.

Extracted candidates must still be validated.

## 4. Sender-domain clue

File:

`ai/url/link_analysis.py`

Functions:

- `sender_domain_from_address(sender)`
- `analyze_link_with_sender(url, sender="")`
- `analyze_message_links(text, sender="")`

This compares a pasted email sender domain with the destination hostname using a limited literal/subdomain comparison.

A mismatch is a caution signal, not proof of spoofing or phishing.

SPF, DKIM and DMARC are not checked.

## 5. Important integration boundary

Srusti owns the FastAPI endpoints, Firebase authentication, rate limiting and overall risk combination.

Debashree's module must not bypass authentication.

The existing URL endpoint remains:

`POST /api/analyze/url`

The existing text endpoint remains:

`POST /api/analyze/text`

Do not change request or response field names without team approval.

The local multi-link helper returns integration records, not the public API response format.

## 6. Official-domain validation

The detector does not currently claim that a website impersonates any particular institution.

Srusti must provide independently verified official-domain records before a specific official-domain comparison is introduced.

## 7. Security and privacy

- No website visits or HTTP requests.
- No DNS lookups.
- No raw personal email/SMS storage.
- No real suspicious URLs opened.
- No unverified fraud accusations.
- Invalid URL input returns `unable_to_assess`.

## 8. Test evidence

Day 1:

`docs/debashree/test_results_nov11.txt`

Day 2:

`docs/debashree/test_results_nov12.txt`

JSON examples:

`docs/debashree/url_day2_samples.json`

## 9. Known limitations

- URL-only lexical rules are not proof of fraud.
- Low concern does not guarantee safety.
- URL extraction is limited to explicit HTTP/HTTPS strings in text.
- The sender hostname comparison is not a full organizational-domain comparison.
- A pasted sender email is not authenticated.
- Legitimate third-party destinations may differ from the claimed sender domain.
- Brand similarity and official ownership checks are not implemented.

## 10. Requested review

Srusti should review:

1. `analyze_url()` compatibility.
2. URL extraction behavior.
3. Sender-domain clue wording.
4. Six-field response consistency.
5. Test results and invalid-input behavior.
6. Combined SMS/email integration approach.

## 11. Review status

**Pending Srusti approval.**

No backend API fields have been changed.
