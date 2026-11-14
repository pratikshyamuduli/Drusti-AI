# Drusti AI — Day 4 Technical Judge Evidence

## 1. Purpose

This document presents technical evidence for the Drusti AI URL Detection and Explainability module.

It records the detector outputs for an ordinary URL and a suspicious-looking URL, compares their risk classifications, and documents the module's explainability features and limitations.

## 2. Ordinary URL Test

**Test URL:** `https://example.com/about`

**Observed detector output:**

- **Risk level:** `low`
- **Scam type:** `unknown`
- **Signals:** `[]`
- **Reasons:** `[]`
- **Safe actions:** Present
- **Limitations:** Present

**Interpretation:** The detector classified the ordinary example URL as Low risk and did not identify any structural warning signals.

**Evidence screenshot:** `day4_ordinary_url.png`

![Ordinary URL detector output](day4_ordinary_url.png)

## 3. Suspicious-Looking URL Test

**Test URL:** `http://192.0.2.10/urgent/verify`

**Observed detector output:**

- **Risk level:** `high`
- **Scam type:** `unknown`
- **Triggered signals:**
  - `ip_address_host`
  - `credential_or_urgency_words`

**Reasons returned:**

1. The destination uses a numeric IP address instead of a normal domain name.
2. The URL path or query contains terms associated with verification, urgency or account credentials.

**Interpretation:** The detector classified this URL as High risk because it contains a numeric IP address and words associated with verification or urgency.

These are structural warning indicators, not proof that the destination is fraudulent.

**Evidence screenshot:** `day4_suspicious_url.png`

![Suspicious-looking URL detector output](day4_suspicious_url.png)

## 4. Comparison of Ordinary and Suspicious-Looking URLs

| Comparison | Ordinary URL | Suspicious-Looking URL |
|---|---|---|
| Test URL | `https://example.com/about` | `http://192.0.2.10/urgent/verify` |
| Risk level | Low | High |
| Scam type | unknown | unknown |
| Triggered signals | None | `ip_address_host`, `credential_or_urgency_words` |
| Detector interpretation | No structural warning signals were identified. | Numeric IP address and verification/urgency-related words were identified. |

**Key observations:**

1. The ordinary URL received a Low risk classification with no triggered signals.
2. The suspicious-looking URL received a High risk classification with two triggered signals.
3. The detector uses structural URL indicators to assign risk levels.
4. A High risk result is a warning, not proof that a website is fraudulent.
5. A Low risk result does not guarantee that a website is safe.

**Conclusion:** The two test cases demonstrate how the URL detector identifies different structural warning patterns and explains its classifications through signals and reasons.

## 5. Explainability and API Compatibility

The URL detection module provides explainability through its structured response.

The existing six-field API contract is:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

These fields help users understand the detector's classification, identify the structural indicators that contributed to the result, and review recommended precautions.

The API contract was retained during the final verification.

## 6. Limitations and Final Conclusion

### Limitations

1. The detector performs structural URL analysis and does not visit or inspect the actual website.
2. It does not verify website ownership, domain reputation or website authenticity.
3. A High risk classification is a warning and does not prove that a URL is fraudulent.
4. A Low risk classification does not guarantee that a URL is safe.
5. Legitimate URLs containing words such as `verify`, `login` or `password` may sometimes receive warning signals.
6. The detector does not authenticate email senders using SPF, DKIM or DMARC.
7. QR testing confirms compatibility with decoded URL payloads; it does not establish that every camera-scanning or payment workflow is safe.

### Final Conclusion

The URL detection and explainability module was evaluated using ordinary and suspicious-looking synthetic URLs. The detector returned different risk classifications and provided signals and explanations for its results.

The evidence demonstrates the module's structural URL analysis and explainability capabilities while clearly documenting its limitations. Existing risk thresholds and the six-field API contract were retained during this verification.

The module should be treated as a preliminary warning system to help users identify potentially suspicious URLs, not as a guarantee of website safety.