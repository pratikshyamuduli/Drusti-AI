# Drusti AI - November 15 Integration Contract Review

**Name:** Srusti Swarupa Mohapatra  
**Role:** Backend & AI/ML Integration Lead  
**GitHub Branch:** `app-backend`  
**Date:** November 15, 2026  
**Project:** Drusti AI - Revised MVP

## 1. Existing API Contract

The existing FastAPI backend provides the following analysis endpoints:

- `POST /api/analyze/text` - SMS and email analysis.
- `POST /api/analyze/url` - Manual, SMS, QR-decoded and email URL analysis.
- `GET /api/verification` - Curated official-service verification information.

The analysis endpoints must preserve exactly six response fields:

- `risk_level`
- `scam_type`
- `signals`
- `reasons`
- `safe_actions`
- `limitations`

The supported risk levels are:

- `low`
- `medium`
- `high`
- `unable_to_assess`

The existing request models accept:

**Text analysis:**
- `source`: `sms` or `email`
- `text`: 1-5000 characters
- `subject`: Maximum 300 characters
- `sender`: Maximum 320 characters

**URL analysis:**
- `source`: `manual`, `sms`, `qr` or `email`
- `url`: 1-2048 characters

No incompatible changes to the Flutter-facing API are approved.

### Local Verification Results

**Status: PASS**

Verified the existing `AnalysisResponse`, `TextRequest` and `URLRequest` models in `backend/main.py`.

Executed a synthetic KYC email analysis using the existing backend detector adapter.

**Actual output:**

```text
FIELDS: ['limitations', 'reasons', 'risk_level', 'safe_actions', 'scam_type', 'signals']
RISK: high
SIGNALS: ['kyc_account_threat']
```

**Conclusion:** The existing six-field response contract is preserved, and the tested KYC account-threat message triggers the expected warning signal.

This verification covers the local detector adapter and response-model inspection. It is not a new live HTTP endpoint or Flutter end-to-end test.

## 2. Odia Scam Risk Analysis

**Feature owner:** Shakti  
**Backend integration owner:** Srusti  
**GitHub branch:** `ai-sh`

### GitHub Verification

Shakti's November 15 commit was identified:

`92b07c2 - Nov 15: Add conservative Odia scam rules, synthetic cases and QA foundations`

The commit establishes that November 15 Odia reference work is available for review.

### Integration Requirements

- Retain the existing SMS/email analysis endpoint.
- Accept Odia Unicode text through the existing `text` request field.
- Integrate only reviewed Odia scam indicators.
- Provide explainable signals and reasons for detected warnings.
- Use conservative fallback behavior for ambiguous or unsupported messages.
- Preserve the existing six-field API response.
- Protect ordinary messages against unnecessary scam warnings.
- Preserve existing English SMS/email regression behavior.
- Do not report English spam-model accuracy as Odia scam-detection accuracy.

### Review Status

**Interface requirements reviewed; implementation pending.**

The existing backend text request model supports Unicode strings, including Odia text.

Shakti's November 15 commit has been identified, but this review does not establish that her Odia classifier has already been integrated into FastAPI or passed backend integration tests.

The next step is to review the actual Odia implementation and test evidence before integration.

## 3. Cross-Channel Scam Intelligence Lite

**Reference implementation owner:** Debashree Behera  
**Backend/security reviewer:** Srusti  
**Client consent and storage owner:** Pratikshya  
**GitHub branch:** `ai-de`

### Reviewed Files

- `ai/url/cross_channel_reference.py`
- `docs/debashree/nov15_fingerprint_design.md`

### Reference Functionality

The reference implementation supports:

- Normalization of HTTP/HTTPS URL hostnames.
- Reuse of the existing URL parser.
- Exact normalized-hostname comparison.
- Rejection of invalid or unsupported URLs.
- Rejection of URLs containing username or password information.
- Matching across supported SMS, QR-decoded and manually entered URL sources.
- Keyed HMAC-SHA-256 fingerprint generation.
- Constant-time digest comparison using `hmac.compare_digest`.

The fingerprint function requires a secret supplied as bytes with a minimum length of 32 bytes.

### Security and Privacy Boundaries

- A repeated hostname is not proof of fraud.
- A hostname match does not prove coordinated scam activity.
- The reference does not perform network requests.
- The reference does not persist user history.
- The reference compares complete normalized hostnames, not registrable domains.
- Public Suffix List-based domain matching is not implemented.

### Test Evidence

Debashree's November 15 documentation reports:

- Cross-channel reference tests: **15 passed**
- Full project test suite: **139 passed**

These are Debashree's documented results and have not been independently rerun during this review.

### Review Status

**Reference design reviewed and accepted for further integration testing.**

The offline Python reference is suitable for continued review and integration planning.

Actual user-visible matching, secure Android storage, consent controls and end-to-end functionality remain pending.

No production-ready cross-channel matching claim is approved at this stage.

## 4. Privacy-Preserving Fingerprinting

**Reference owner:** Debashree Behera  
**Security reviewer:** Srusti  
**Mobile implementation owner:** Pratikshya

### Reviewed Algorithm

The reference generates an HMAC-SHA-256 digest from a normalized URL hostname using a supplied secret key.

The design requires:

- A unique per-device secret generated using a cryptographically secure random-number generator.
- OS-backed secure key storage.
- Explicit user opt-in before retaining history.
- No storage of raw SMS or email messages.
- No real secrets committed to GitHub.
- Limited approved metadata only.
- A clear-history mechanism that removes stored records.
- An opt-out mechanism that stops new history recording.
- No server-side history by default.

### Implementation Limitations

The current Python reference does not implement:

- Android consent screens.
- Secure Android key generation and storage.
- Persistent fingerprint history.
- Clear-history user interface.
- Complete cross-channel Flutter integration.

If secure persistent storage cannot be completed and verified, the team may use temporary consented in-session matching and must disclose that limitation.

### Review Status

**Privacy design requirements reviewed; persistent implementation not yet verified.**

The HMAC-SHA-256 reference is acceptable for further development.

Persistent privacy-preserving fingerprinting must not be described as implemented until secure storage, consent, deletion and integration tests pass.

## 5. Lookalike-Domain Detection Lite

**Feature owner:** Debashree Behera  
**Backend reviewer:** Srusti  
**GitHub branch:** `ai-de`

### Reviewed Files

- `ai/url/lookalike_reference.py`
- `docs/debashree/nov15_lookalike_review.md`

### Reference Functionality

The offline prototype provides conservative comparisons between a URL hostname and a supplied reference domain.

It supports:

- Exact reference-host comparison.
- Genuine subdomain recognition.
- Detection of illustrative misleading domain placement.
- Invalid URL handling.
- Invalid reference-domain handling.
- A neutral result when hostnames do not match.

The prototype does not automatically elevate the existing URL risk classification.

### False-Positive Review

The following November 14 URL audit cases remain relevant:

- **D04:** Legitimate `/verify` paths may trigger unnecessary warnings.
- **D05:** Legitimate `/password` paths may trigger unnecessary warnings.
- **D06:** Multiple subdomains may be incorrectly treated as suspicious.
- **D07:** Percent-encoded characters may trigger warnings without sufficient evidence.

These are potential false-positive observations, not confirmed real-world fraud classifications.

Lookalike-domain rules must avoid treating ordinary URL paths, encoding or hostname complexity alone as proof of impersonation.

### Security Requirements

- Use independently verified and curated official domains.
- Distinguish genuine subdomains from misleading hostname placement.
- Do not invent official domain ownership.
- Treat hostname mismatches as insufficient proof of impersonation.
- Preserve the existing six-field API response contract.
- Do not automatically increase risk levels without an approved policy.

### Known Limitations

The current reference does not provide:

- Full registrable-domain analysis.
- Public Suffix List-based ownership boundaries.
- Comprehensive Unicode confusable-domain detection.
- DNS or webpage verification.
- Proof of real-world website impersonation.

### Review Status

**Conservative reference reviewed and accepted for further testing.**

The following decisions remain pending:

1. Approval of the curated official-domain list.
2. Approval of new warning signals.
3. Approval of user-facing explanation wording.
4. Approval of any effect on URL risk classification.
5. Integration regression and false-positive testing.

Existing URL thresholds remain unchanged unless separately reviewed and approved.

## 6. Final Integration Decisions

The following decisions apply to the revised MVP:

1. Preserve the existing six-field API response contract.
2. Keep the existing FastAPI analysis endpoints compatible with Flutter.
3. Integrate only reviewed Odia scam-detection rules.
4. Preserve existing English SMS/email behavior.
5. Use conservative hostname and lookalike-domain comparisons.
6. Do not treat domain matches or mismatches as proof of fraud.
7. Require explicit consent before retaining cross-channel history.
8. Do not store full SMS or email histories.
9. Require secure key management before enabling persistent fingerprinting.
10. Do not claim Odia model accuracy without separate evaluation.
11. Do not change URL risk thresholds without approved testing.
12. Do not merge unreviewed team branches.
13. Do not describe offline reference implementations as production-ready features.
14. Keep explainable warnings distinct from confirmed fraud findings.

## 7. Next Steps - November 16

### Backend and AI Integration

- Review Shakti's Odia implementation and actual test evidence.
- Integrate approved Odia rules into the existing text-analysis flow.
- Preserve the existing response contract and English regression behavior.
- Review Debashree's cross-channel and lookalike regression tests.
- Agree on the curated official-domain list and warning policy.

### Security and Privacy

- Strengthen request-body size enforcement when `Content-Length` is missing or unreliable.
- Verify authentication and safe error handling after integration.
- Coordinate secure client-side fingerprint storage and consent requirements.
- Avoid persistent user-history storage until privacy controls are verified.

### Testing and Coordination

- Run backend regression tests.
- Record actual test counts and failures.
- Verify Flutter compatibility after approved integration.
- Review Android release blockers with Pratikshya.
- Prepare evidence for the revised MVP demonstration.

## 8. Overall Review Summary

**November 15 Work Block B: Integration contract review completed.**

### Verified

- Existing FastAPI request models inspected.
- Six-field analysis response contract confirmed.
- Synthetic KYC account-threat detection verified locally.
- Shakti's November 15 Odia reference commit identified.
- Debashree's cross-channel fingerprint reference reviewed.
- Debashree's privacy requirements reviewed.
- Debashree's conservative lookalike reference reviewed.
- Integration compatibility and security boundaries documented.

### Pending

- Actual Odia classifier integration and regression testing.
- Persistent cross-channel matching implementation.
- Secure Android key storage and consent controls.
- Curated official-domain and lookalike warning-policy approval.
- Backend and Flutter end-to-end verification.
- Additional security hardening and release regression testing.

**Final decision:** The revised feature interface and security boundaries are documented and suitable for continued development. The reviewed offline reference designs may proceed to further integration testing, but production readiness and final feature acceptance remain subject to implementation, privacy verification and regression results.