# Drusti AI — November 17 URL/QR and Fingerprinting Abstract Sign-off

**Author:** Debashree Behera
**Branch:** `ai-de`
**Date:** November 17, 2026

## Proposed Abstract Contribution

Drusti AI incorporates a Python-based URL analysis component designed to identify structural warning indicators in manually submitted URLs and links supplied through supported input workflows. The shared analysis logic examines URL characteristics and provides explainable indicators and safety recommendations without visiting potentially suspicious websites. The intended integration covers pasted URLs, QR-decoded URLs, and URLs extracted from supported SMS and manually submitted email inputs.

Conservative lookalike-domain checks compare normalized hostnames against supplied reference domains and distinguish observed structural differences from verified impersonation.

The project also includes reference logic for cross-channel hostname matching, allowing the same normalized host to be identified across supported input sources. An HMAC-SHA-256 reference demonstrates a potential privacy-conscious fingerprinting approach. Persistent privacy-preserving matching in the Android application requires explicit consent, secure device-specific key management and verified local history controls. The reference implementation alone does not establish that these protections are fully integrated into the Android application.

The November 17 automated test evidence records 232 passing tests in the full regression run and 11 passing tests in the cross-channel reference test run. Manual Android testing also records URL analysis, QR URL analysis, QR plain-text handling, email analysis, online-analysis consent denial and camera permission allowed/denied behavior. These results do not establish complete SMS notification extraction or production cross-channel fingerprinting on Android.

The system communicates risk indicators rather than definitive proof of fraud. Testing uses synthetic URL examples and regression cases, while production availability and end-to-end Android behavior must be established separately through actual implementation and device evidence.

## Factual Review Notes

- URL structural analysis and XAI are implemented in Python.
- Synthetic lookalike reference tests exist.
- QR/manual Python compatibility is tested.
- Manual Android QR-camera behavior has been tested, including allowed and denied camera permissions.
- Manual Android URL, QR URL, QR plain-text and email workflows have recorded evidence.
- SMS notification extraction has not been established by the available Android manual test evidence.
- Cross-channel HMAC reference tests do not independently prove production secure storage.
- Opt-out, clear-history and production Android Keystore behavior remain unverified.
- The reference does not detect every visually confusable domain.
- Domain matching does not establish a coordinated scam campaign.
- The URL detector does not perform webpage-content or malware analysis.
- A low-risk result is not a guarantee that a URL is safe.

**Submission to:** Shakti and Srusti for abstract consolidation and technical approval.

**Sign-off status:** Proposed contribution submitted for review; final technical approval pending.