# Drusti AI — November 17 URL/QR and Fingerprinting Abstract Sign-off

**Author:** Debashree Behera
**Branch:** `ai-de`
**Date:** November 17, 2026

## Proposed Abstract Contribution

Drusti AI incorporates a Python-based URL analysis component designed to identify structural warning indicators in links extracted from supported SMS notifications, manually submitted emails, pasted URLs and user-initiated QR scans. The shared analysis logic examines URL characteristics and provides explainable indicators and safety recommendations without visiting potentially suspicious websites. Conservative lookalike-domain checks compare normalized hostnames against supplied reference domains and distinguish observed structural differences from verified impersonation.

The project also includes reference logic for cross-channel hostname matching, allowing the same normalized host to be identified across supported input sources. An HMAC-SHA-256 reference demonstrates a potential privacy-conscious fingerprinting approach. Persistent privacy-preserving matching in the Android application requires explicit consent, secure device-specific key management and verified local history controls.

The system communicates risk indicators rather than definitive proof of fraud. Testing uses synthetic URL examples and regression cases, while production availability and end-to-end Android behavior must be established separately through actual device evidence.

## Factual Review Notes

- URL structural analysis and XAI are implemented in Python.
- Synthetic lookalike reference tests exist.
- QR/manual Python compatibility is tested.
- Android QR-camera behavior requires real-device confirmation.
- Cross-channel HMAC reference tests do not independently prove production secure storage.
- The reference does not detect every visually confusable domain.
- Domain matching does not establish a coordinated scam campaign.
- The URL detector does not perform webpage-content or malware analysis.

**Submission to:** Shakti and Srusti for abstract consolidation and technical approval.