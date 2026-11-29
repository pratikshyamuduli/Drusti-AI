# Drusti AI â€” QR Payload Fixture Review

**Project:** Drusti AI
**Owner:** Shakti Saranjana Pradhan
**Review Date:** November 14, 2026
**GitHub Branch:** `ai-sh`
**Fixture File:** `docs/shakti/qr_payload_review.csv`
**Review Script:** `ai/sms/day4_qr_fixture_review.py`

---

## 1. Purpose

This document records the QR payload fixture review carried out for Drusti AI.

The purpose of this review was to check how different types of synthetic decoded QR payloads are classified before they are handled by the relevant application components.

The review covers:

- HTTP and HTTPS URLs.
- Ordinary text.
- UPI payment URI payloads.
- Malformed URLs.
- Non-HTTP URI schemes.

**Important:** This was a Python fixture-classification test. It did not test live QR camera scanning, website safety, payment processing or backend API routing.

## 2. Review Files

| File | Responsibility |
|---|---|
| `docs/shakti/qr_payload_review.csv` | Contains six synthetic QR payload fixtures and their expected handling |
| `ai/sms/day4_qr_fixture_review.py` | Classifies each fixture and compares the result with its expected payload type |

The script reads the CSV file using Python's `csv` module and classifies the decoded payload using `classify_payload()`.

## 3. Payload Classification Logic

The function `classify_payload(value)` performs the following checks:

1. Non-string values are classified as `unsupported`.
2. Empty strings are classified as `empty`.
3. Payloads beginning with `upi://` are classified as `upi_uri`.
4. Payloads beginning with `mailto:` are classified as `non_http_uri`.
5. HTTP or HTTPS payloads are parsed using Python's `urlsplit()`.
6. HTTP/HTTPS payloads with a hostname are classified as `http_url`.
7. HTTP/HTTPS payloads without a valid hostname are classified as `malformed_url`.
8. Other non-empty payloads are classified as `plain_text`.

For the CSV comparison, the expected type `https_url` is mapped to the script's classification type `http_url`.

The script reports each fixture as `PASS` or `REVIEW` based on whether the actual classification matches the expected type.

## 4. Synthetic QR Fixture Dataset

The CSV contains six synthetic decoded payloads.

| ID | Payload Type | Example Payload | Expected Handling | Owner |
|---|---|---|---|---|
| QR01 | HTTPS URL | `https://example.com/about` | Route to URL detector | Debashree |
| QR02 | HTTPS URL | `https://verify.other.example/login` | Route to URL detector | Debashree |
| QR03 | Plain text | `Welcome to Drusti AI` | Show text type and limitation | Pratikshya |
| QR04 | UPI URI | `upi://pay?pa=demo@upi&pn=Demo` | Show UPI type without safety claim | Pratikshya |
| QR05 | Malformed URL | `https://` | Unable to assess as URL | Debashree |
| QR06 | Non-HTTP URI | `mailto:demo@example.com` | Show non-web type | Pratikshya |

These are synthetic fixtures prepared for testing. They are not collected QR scans from real users.

## 5. Fixture Review Results

The November 14 Day 4 QA report recorded the following result:

<badge color="success">6/6 synthetic fixtures passed</badge>

| Review Item | Recorded Result |
|---|---|
| HTTP/HTTPS URL classification | PASS |
| Ordinary text classification | PASS |
| UPI URI classification | PASS |
| Malformed URL classification | PASS |
| Non-HTTP URI classification | PASS |
| Total fixture checks | 6/6 passed |

The result indicates that all six fixture payloads matched their expected payload classifications in the recorded review.

It does not establish that the expected application handling actions were executed successfully.

## 6. Team Responsibility and Integration Handoff

The fixture CSV records the following ownership:

| Component | Assigned Owner | Expected Responsibility |
|---|---|---|
| URL payloads | Debashree | URL detector handling |
| Plain-text payloads | Pratikshya | Display text type and limitation |
| UPI payloads | Pratikshya | Display UPI type without a safety claim |
| Non-HTTP URI payloads | Pratikshya | Display non-web type |
| Malformed URL payloads | Debashree | Preserve unable-to-assess handling |

The fixture review provides input for coordination between the QR scanning, URL analysis and frontend components.

It does not independently verify that these components are connected end to end.

## 7. Scope of Verification

### Verified by the fixture review

- Six synthetic payloads were included in the CSV.
- The Python script classifies payload types.
- The script compares actual and expected classifications.
- The Day 4 QA record reports six successful fixture checks.

### Not verified by this script

- Live QR camera scanning.
- QR decoding from physical images.
- Navigation from the Flutter application to the URL detector.
- Backend API routing.
- Website reputation or destination safety.
- UPI payment initiation or processing.
- Whether a decoded QR destination is trustworthy.
- End-to-end application behavior for every payload type.

A successful payload classification must not be presented as proof that the QR destination is safe.

## 8. Responsible AI and Safety Considerations

QR payloads can contain different types of information, including web addresses, ordinary text and payment-related URI schemes.

The application should not treat every decoded payload as a trustworthy destination.

Important considerations include:

1. A valid HTTP/HTTPS URL is not necessarily safe.
2. A UPI URI identifies a payment-related payload but does not establish whether the payment request is legitimate.
3. Ordinary text should not automatically be treated as a website address.
4. Malformed or unsupported payloads should not receive unsupported safety claims.
5. QR decoding alone does not establish whether a destination is trustworthy.

## 9. Supporting Evidence

| File | Evidence Provided |
|---|---|
| `ai/sms/day4_qr_fixture_review.py` | Payload classification logic |
| `docs/shakti/qr_payload_review.csv` | Six synthetic payload fixtures |
| `docs/shakti/day4_bilingual_qa.md` | November 14 QA result and review limitations |

## 10. Conclusion

The November 14 QR payload fixture review recorded six successful synthetic fixture classifications.

The review covered web URLs, ordinary text, UPI URIs, malformed URLs and non-HTTP URI schemes.

This work provides a basic classification check for decoded QR payloads and supports coordination between the QR frontend and URL-analysis components.

**Final status:** Synthetic QR payload fixture classification recorded as PASS (6/6). Live camera scanning, backend routing, payment processing and end-to-end QR safety verification are outside the scope of this test.