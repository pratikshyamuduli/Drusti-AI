
# Drusti AI - URL XAI Signal Register

**Date:** November 11, 2026  
**Owner:** Debashree Behera  
**Module:** URL Detection and Explainable AI

## 1. Purpose

This document explains the URL warning signals
used by the Drusti AI URL detector.

The detector identifies URL structure indicators
and provides understandable explanations to users.

These indicators do not prove that a website is fraudulent.

## 2. URL Detection Signals

| Signal ID | Explanation |
|---|---|
| ip_address_host | The destination uses a numeric IP address instead of a normal domain name. |
| userinfo_present | The URL contains user information before @, which may confuse the visible destination. |
| punycode_hostname | The hostname contains encoded international domain characters that deserve inspection. |
| many_subdomains | The hostname contains many subdomain levels. |
| long_hostname | The destination hostname is unusually long. |
| repeated_hyphens | The hostname contains repeated hyphens. |
| credential_or_urgency_words | The URL path or query contains terms associated with verification, urgency or account credentials. |
| multiple_encoded_characters | The URL contains several percent-encoded characters, making it harder to inspect. |

## 3. Risk Interpretation

### Low
No defined structural warning signals were detected.

### Medium
One or more warning signals were detected,
with fewer than 3 heuristic points.

### High
The combined heuristic score is 3 points or more.

### Unable to Assess
The input is invalid, unsupported or cannot
be safely parsed by the current detector.

## 4. Safe Actions

- Do not share OTPs or passwords.
- Avoid entering payment information on suspicious links.
- Verify the destination through an independently
  established official website or application.
- Do not trust contact details supplied by a
  potentially suspicious message.

## 5. Technical Limitations

- The detector does not open URLs.
- The detector does not download website content.
- DNS reputation is not checked.
- Official-domain comparison is not implemented yet.
- URL structure alone cannot prove fraud.
- A legitimate website may trigger warning signals.
- A phishing website may not trigger any current rules.
- A Low result does not guarantee safety.
- Risk scores are heuristic concern bands,
  not calibrated probabilities.

## 6. Integration Notes

Python function:

`analyze_url(url)`

Python module:

`ai/url/url_detector.py`

The backend should display the actual reasons
returned by the detector.

It must not invent explanations or claim
independent verification that did not occur.

## 7. Review

Srusti should review the detection signals,
risk thresholds and output compatibility
before backend integration.

## November 12 - Evidence Mapping Rules

### Purpose

The Drusti AI URL detector must explain only
the warning indicators actually observed.

### Required mapping

Every signal must have one explanation.

The order of explanations must match the
order of signal identifiers in the result.

The detector must not add explanations for
signals that did not trigger.

### Verification policy

Official-domain verification is not implemented
in the Day 2 URL detector.

The team must not claim:
- A website is owned by a particular bank.
- A domain is on an official blacklist.
- A destination is a confirmed impersonation.
- The URL is guaranteed safe.

Srusti is responsible for the independently
verified official-domain directory.

Only after verified official records are supplied
and reviewed may a specific official-domain
comparison be introduced.

### Risk scores

Low means no defined warning signals were detected.

Medium means some structural caution indicators
were observed.

High means multiple weighted heuristic indicators
were observed.

These are not calibrated probabilities.

### Privacy

The detector does not send URLs to third-party
services or download website content.

No real personal SMS or email messages are used
as test fixtures.

### Sender-domain comparison

A sender-versus-link hostname mismatch may be
reported as an unverified clue.

Pasted sender addresses are not authenticated.

SPF, DKIM and DMARC are not validated by this
offline comparison.

A legitimate email may contain links to a
different domain, including a service provider.

### Review requirement

Srusti must approve:
- New evidence signals
- Risk threshold changes
- Shared API output changes
- Official-domain matching behavior
