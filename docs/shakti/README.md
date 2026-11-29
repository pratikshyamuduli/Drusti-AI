# Drusti AI â€” Shakti's AI/ML Documentation

**Developer:** Shakti Saranjana Pradhan
**Project:** Drusti AI
**GitHub Branch:** `ai-sh`
**Role:** SMS/Email AI/ML Development, Odia Risk Analysis and Localization
**Documentation Period:** November 11â€“18, 2026

---

## 1. Overview

This directory contains the technical documentation, testing records, model information, integration handoffs and supporting evidence for Shakti's AI/ML contributions to the Drusti AI project.

The documentation covers the English SMS spam-classification baseline, selected Indian scam-pattern rules, email text-analysis preparation, the Odia rule-based detection prototype, bilingual warning resources, QR payload fixture review and integration coordination.

All documented results should be interpreted within their stated testing scope. Synthetic testing and local verification do not establish real-world fraud-detection accuracy or complete production readiness.

## 2. Documentation Index

| File | Description |
|---|---|
| `progress.md` | Chronological development progress and completed activities |
| `testing_and_qa.md` | Automated testing, regression results and QA evidence |
| `model_documentation.md` | English SMS model, dataset, training configuration and limitations |
| `odia_detection.md` | Odia rule-based detection logic, synthetic evaluation and limitations |
| `localization.md` | English/Odia warning resources and localization validation |
| `integration_and_handoff.md` | AI component responsibilities, integration details and handoff status |
| `qr_payload_review.md` | Synthetic QR payload classification review |

## 3. Main Development Responsibilities

The documented AI/ML responsibilities include:

- Developing an English SMS spam-classification baseline.
- Preparing selected Indian scam-pattern examples and detection rules.
- Developing reusable SMS/email text-analysis functionality.
- Preparing an Odia rule-based scam-warning prototype.
- Maintaining English and Odia warning-message resources.
- Performing regression testing and documenting test results.
- Reviewing synthetic QR payload fixtures.
- Coordinating AI component integration with the backend and Flutter teams.

## 4. Important Technical References

| Component | Source |
|---|---|
| SMS text detector | `ai/sms/text_detector.py` |
| English model training | `ai/sms/train_model.py` |
| Odia rule-based detector | `ai/sms/odia_rules.py` |
| Localization resources | `ai/sms/warning_strings.json` |
| Localization test | `ai/sms/test_localization.py` |
| QR fixture review script | `ai/sms/day4_qr_fixture_review.py` |
| QR fixture dataset | `docs/shakti/qr_payload_review.csv` |

## 5. Testing and Evidence

Testing documentation distinguishes between:

- Historical development test results.
- Synthetic dataset evaluations.
- Automated regression tests.
- Manual case reviews.
- Local backend integration results reported by teammates.
- Pending verification and release approvals.

Supporting evidence files are maintained in the `evidence/` directory.

Historical reports should be read with their original dates and testing scope. Repeated synthetic evaluations must not be interpreted as independent real-world validation.

## 6. Team Integration Responsibilities

| Team Member | Documented Responsibility |
|---|---|
| Shakti | SMS/Email AI/ML analysis, Odia risk analysis and localization |
| Debashree | URL analysis |
| Pratikshya | Flutter frontend and QR scanning |
| Srusti | Backend integration and deployment |

Integration results attributed to another team member are identified as reported by that member and should not be interpreted as independently verified by Shakti.

## 7. Important Limitations

- The English ML baseline was trained using English SMS spam data.
- The Odia detector is rule-based, not a separately trained Odia ML model.
- Synthetic examples do not establish real-world detection accuracy.
- An `unable_to_assess` result does not mean a message is safe.
- QR payload classification does not establish destination safety.
- Manual email analysis does not imply automatic inbox monitoring.
- Local testing does not independently establish production deployment readiness.

## 8. Documentation Maintenance

This directory is limited to Shakti's AI/ML work and related integration evidence.

When updating documentation:

1. Preserve original test dates and results.
2. Distinguish implemented functionality from planned work.
3. Attribute teammate-reported integration results correctly.
4. Do not present synthetic test results as real-world accuracy.
5. Retain relevant CSV and TXT evidence files.
6. Keep historical records available until the consolidated documentation has been reviewed.

---

**Documentation scope:** Shakti's AI/ML contributions to Drusti AI.