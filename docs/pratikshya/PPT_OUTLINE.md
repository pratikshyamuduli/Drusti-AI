# Drusti AI — November 15 Official Hackathon PPT Outline

**Project:** Drusti AI  
**Tagline:** Your digital eyes against fraud.  
**Hackathon:** Odisha AI Hackathon 2026  
**Author and Presentation Lead:** Pratikshya Muduli  
**GitHub Branch:** `app-frontend`  
**Planning Date:** November 15, 2026  
**Template:** `Odisha_AI_Hackathon_Idea_Pitchdeck_Template_White_Theme.pptx`  
**Status:** Content planning completed; final slide editing deferred until after November 18 tasks.

---

## 1. Purpose

This document prepares the official Drusti AI idea-pitch presentation according to the uploaded Odisha AI Hackathon 2026 White Theme template.

The presentation will be populated after completing November 18 release testing, technical reviews and final feature verification.

The final presentation must distinguish:

1. Features implemented and successfully demonstrated.
2. Features implemented but not fully verified.
3. UI prototypes and reference implementations.
4. Deferred and future-scope features.

Only verified project evidence will be presented as working functionality.

## 2. Official PPT Template

**Template file:** `Odisha_AI_Hackathon_Idea_Pitchdeck_Template_White_Theme.pptx`

The uploaded template contains nine slides:

| Slide | Official Section | Planned Drusti AI Content |
|---|---|---|
| 1 | Cover | Project identity, team, region and contact |
| 2 | Introduction | Idea summary, cybersecurity impact, target users and maturity |
| 3 | Problem | Odisha digital-fraud problem and verified evidence |
| 4 | Solution & Innovation | Inputs, analysis, explainable output and safe user actions |
| 5 | AI Model & Technical Plan | Datasets, models, architecture, evaluation and responsible AI |
| 6 | Outcomes | Prototype deliverables, measurable results and limitations |
| 7 | Societal Relevance | Odisha-specific value, accessibility, privacy and adoption |
| 8 | Team & Next Steps | Team roles, milestones, support requirements and closing statement |
| 9 | How to Participate | Organizer-provided submission instructions |

**Template preservation rules:**

- Preserve mandatory headings, organizer identity and official branding.
- Keep SOA–CII identified as the Innovation Partner.
- Verify the four hosting partners before adding their names or logos.
- Do not invent organizer affiliation or partnership details.
- Confirm the official regional category before filling the cover slide.
- Preserve Slide 9 unless the organizers explicitly direct its removal or modification.
- Use the organizer's required file format for submission.

## 3. Slide 1 — Cover

**Official heading:** Odisha AI Hackathon 2026 — Idea Pitch Deck

**Project / Idea Name:** Drusti AI

**Tagline:** Your digital eyes against fraud.

**Team / Startup:** Drusti AI

**Region:** Pending confirmation of the correct official regional category.

**Team Lead:** Pratikshya Muduli

**Email:** Approved team contact email to be confirmed before submission.

**Design requirements:**

- Retain the official White Theme layout.
- Retain official hackathon branding.
- Use approved team/project information only.
- Verify all partner identities and logos.

## 4. Slide 2 — Introduction

**Official section:** The Idea at a Glance

### Idea Summary

Drusti AI is an Odisha-focused Android fraud-awareness application that helps users analyze suspicious URLs, QR destinations and manually submitted emails.

The application provides explainable risk indicators, observed reasons, recommended safe actions and independent official verification resources.

It aims to make digital-fraud awareness more accessible through plain-language communication and regional-language support.

### Impact Area

Cybersecurity and digital inclusion.

### Target Users

- Citizens using digital payments and online services.
- Odia-speaking users.
- First-time and less-experienced internet users.
- People who need understandable guidance about suspicious digital communications.

### Why Now?

Digital fraud increasingly exploits urgency, impersonation, deceptive links and requests for sensitive information.

Users benefit from tools that explain warning signs and encourage independent verification.

### Current Maturity

Working Android prototype with verified Firebase sign-in, navigation, QR scanning, URL analysis, Email analysis and user-facing safety guidance.

**Limitation:** Automatic Android SMS fraud-warning functionality has not been demonstrated successfully end to end.

## 5. Slide 3 — Problem

**Official section:** Define the Problem Before Pitching the Technology

### The Problem

Digital fraudsters use misleading communication and pressure tactics to obtain sensitive credentials, redirect payments or persuade users to trust suspicious websites.

Common examples include:

- Fake KYC updates.
- OTP and password requests.
- Urgent account suspension warnings.
- Suspicious payment links.
- Courier and employment impersonation.
- Fake electricity disconnection notices.
- Deceptive QR destinations.

### Who Is Affected?

People relying on digital financial services, online communication and government or commercial platforms.

Regional-language accessibility and cybersecurity literacy are important design considerations for users in Odisha.

### Evidence / Baseline

The Drusti AI Feature Roadmap cites an Odisha Assembly response reported in March 2026:

- 49,426 cyber-fraud complaints recorded through the National Cyber Crime Reporting Portal in Odisha during 2025.
- ₹432.28 crore in reported financial losses.

These statistics represent reported complaints and losses, not verified counts of unique victims.

**Citation required in final PPT:** The March 2026 Odisha Assembly reporting source identified in the project roadmap.

### Existing Alternatives and Gaps

Existing services provide spam protection, scam review and official cybercrime reporting.

Drusti AI's intended differentiation is the combined journey from suspicious input to understandable evidence, safe actions and independent official verification, with Odisha-focused accessibility.

The project does not claim that multichannel AI fraud detection is unprecedented.

### Problem Statement

Digital users in Odisha may encounter deceptive online communications without receiving understandable, contextual explanations and independently verified next steps.

## 6. Slide 4 — Solution & Innovation

**Official section:** Proposed Solution and What Makes It Innovative

### Input

Supported user-initiated inputs:

- Manually pasted website URLs.
- User-scanned QR codes.
- Manually pasted email content.

SMS text-analysis capability exists in the backend, but automatic Android notification-based SMS monitoring is not part of the verified final demonstration.

### AI / Analysis

The application uses:

- An English SMS/email text classification baseline.
- Explainable scam-pattern indicators.
- URL structure analysis.
- Conservative evidence-based risk reasoning.
- Reviewed Odia risk-analysis capabilities where independently verified.

### Output

The backend returns six required fields:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

The user sees a cautious risk label, observed evidence, recommended actions and uncertainty.

### Action

Users can:

- Avoid sharing passwords or OTPs.
- Independently verify claims.
- Open curated official verification resources.
- Access cybercrime reporting guidance.
- Contact the team through a user-initiated feedback action.

### Innovation / Differentiation

The revised MVP emphasizes:

- Odisha-focused fraud-awareness workflows.
- Evidence-aware and explainable warnings.
- Independent official verification.
- Reviewed Odia-language support.
- Consented cross-channel domain-matching research.
- Privacy-preserving fingerprint design, subject to actual secure-storage verification.

### Current Implementation Boundary

The November 15 domain-matching interface is a prototype with synthetic in-memory examples.

It must not be described as operational persistent fingerprinting or production cross-channel intelligence.

## 7. Slide 5 — AI Model & Technical Plan

**Official section:** AI Model — Data, Method, Evaluation, Safeguards

### Data & Features

**Text baseline:**

- UCI SMS Spam Collection.
- English spam/ham labels.
- Synthetic India-relevant scam examples.
- Separate reviewed Odia-script examples.

**URL analysis:**

- URL structure and hostname indicators.
- User-information and suspicious-domain patterns.
- Credential/urgency-related URL terms.
- Approved official-domain comparisons where performed.
- Synthetic safe regression fixtures.

### Model / Method

- TF-IDF feature extraction.
- Logistic Regression English SMS spam baseline.
- Explainable Indian scam-pattern rules.
- Python URL parsing and deterministic warning indicators.
- Conservative Odia-script rules where verified.

### Deployment Architecture

**Android frontend:** Flutter and Dart.

**Authentication:** Firebase Authentication.

**Backend:** Python FastAPI over HTTPS.

**SMS/Email analysis:** Shakti's text classification and rule components.

**URL and XAI:** Debashree's URL analysis components.

**Integration/security:** Srusti's authenticated backend.

**Android release and UI:** Pratikshya's Flutter and Kotlin implementation.

### Pipeline

1. Collect approved data.
2. Clean and label examples.
3. Train or implement analysis rules.
4. Evaluate using documented tests.
5. Deploy and monitor supported workflows.

### Evaluation Metrics

The final PPT must use verified results supplied by the responsible members.

**English SMS:** Held-out spam/ham evaluation and exact model version.

**Odia:** Separate language-specific test counts and limitations.

**URL:** Regression results, known false positives and safe-case handling.

**Flutter/Android:** Actual installation, QR, navigation and API acceptance evidence.

Do not use English spam-model accuracy as a general fraud-detection accuracy metric.

### Responsible AI

- Explicit consent for sensitive analysis.
- No automatic opening of QR-decoded websites.
- Firebase-secured backend requests.
- Privacy-conscious input handling.
- Explanations tied to observed signals.
- Clear uncertainty and limitations.
- User-controlled feedback.
- No guaranteed safety or fraud-certification claims.

## 8. Slide 6 — Outcomes

**Official section:** Expected Outcomes and How Success Will Be Measured

### Hackathon Deliverable

An Android fraud-awareness prototype demonstrating:

- Firebase sign-in.
- Manual URL analysis.
- QR camera scanning.
- QR URL analysis.
- Manual email analysis.
- Explainable risk results.
- Independent verification and reporting guidance.

### Verified Development Evidence

- Temporary signed APK installation on Samsung: PASS.
- Firebase login and navigation: PASS.
- QR camera scanning on Samsung: PASS.
- QR URL backend result display: PASS.
- Non-web QR handling: PASS.
- QR consent enforcement: PASS.
- Normal Link analysis result display on emulator: PASS.
- Normal Email analysis result display on emulator: PASS.
- Domain-history UI prototype tests: 10/10 PASS.

The domain-history tests verify only the in-memory UI prototype.

### Short-Term Result

Users can submit supported suspicious content and receive explainable warning indicators and recommended safer actions.

### Long-Term Potential

- Expanded Odia-language support.
- Reviewed local domain matching.
- Secure privacy-preserving storage.
- Broader field evaluation and accessibility testing.
- Supported future fraud-awareness integrations.

### Measurement Plan

Use:

- Android acceptance tests.
- URL regression results.
- English SMS/email evaluation metrics.
- Separate Odia test results.
- Consent and privacy test outcomes.
- Pilot usability feedback when available.

### Key Assumption / Risk

The full-featured Android APK was previously blocked by Google Play Protect. The notification listener connects on the emulator, but automatic SMS fraud-warning delivery remains unverified.

## 9. Slide 7 — Societal Relevance

**Official section:** Why This Matters for Odisha

### Societal Value

Help users identify potential scam indicators, interpret suspicious messages and make safer digital decisions.

### Inclusion & Access

- Odisha-focused problem selection.
- Odia-language guidance as supported and verified.
- Understandable risk labels.
- Explanations and recommended actions.
- Accessible navigation and readable interface.
- Independent official verification.

Full Odia UI translation must not be claimed as complete unless validated.

### Sustainability & Risk

- Lightweight mobile interaction.
- Existing cloud backend and Android architecture.
- Transparent privacy and consent.
- Cautious treatment of uncertain outputs.
- Avoidance of unsupported fraud-accuracy claims.
- Real-device installation and compatibility testing.

### Path to Adoption

1. Finalize and validate supported features.
2. Conduct controlled user testing.
3. Improve language accuracy and interface accessibility.
4. Evaluate pilot deployment requirements.
5. Expand responsibly after reviewing security and privacy risks.

### Odisha-Specific Relevance

The project addresses Odisha-relevant scam patterns and accessibility needs, particularly understandable guidance for Odia-speaking users.

No original Odisha field survey or measured fraud reduction is claimed.

## 10. Slide 8 — Team & Next Steps

**Official section:** The Team, the Plan, and What You Need Next

### Team Capability

**Pratikshya Muduli — Team Lead**

- Flutter/Dart frontend.
- Firebase integration.
- Android notification-listener implementation.
- APK signing and physical-device testing.
- Hackathon presentation, video and release coordination.

**Srusti Swarupa Mohapatra — Backend and AI/ML Lead**

- FastAPI backend.
- Firebase token verification.
- Security and API validation.
- Model integration.
- Technical review and supporting document.

**Shakti Saranjana Pradhan — SMS/Email and Odia AI**

- English SMS/email classification.
- Scam-pattern rules.
- Odia-script risk-analysis testing.
- Reviewed language content.
- Model evaluation and documentation.

**Debashree Behera — URL/XAI and Domain Research**

- URL analysis.
- Explainable warning signals.
- Conservative lookalike-domain research.
- Cross-channel normalized-host reference logic.
- Privacy-preserving fingerprint reference testing.

### Build Plan

**Milestone 1:** Verified Android prototype and authenticated detection workflows.

**Milestone 2:** Reviewed Odia, URL/XAI, consent and integration testing.

**Milestone 3:** Final APK decision, approved presentation, demonstration video and submission.

### What We Need

- Mentorship for Android security and deployment.
- Responsible AI and cybersecurity evaluation guidance.
- Odia-language usability testing.
- Potential pilot partners and user feedback.
- Support for privacy-conscious deployment.

### One-Line Close

Drusti AI helps Odisha's digital users recognize suspicious communications and make safer decisions through explainable AI-assisted fraud-risk analysis and independent verification.

### Final Contact

Use the approved team email before submission.

## 11. Slide 9 — Organizer Participation Instructions

The final template slide contains:

- PPT preparation instructions.
- Written abstract requirement.
- Three-minute video requirement.
- Submission Google Form link.
- Regional selection information.
- Final exhibition information.

This slide will be retained unless the organizers instruct otherwise.

The upload requirements and submission schedule must be checked against the live official portal before November 19.

## 12. Required Source and Evidence Checklist

Before completing the final PPT:

- [ ] Confirm organizer template and branding requirements.
- [ ] Confirm official hackathon region.
- [ ] Confirm approved contact email.
- [ ] Verify Odisha fraud statistics citation.
- [ ] Receive Srusti's architecture/security review.
- [ ] Receive Shakti's final English and Odia evaluation results.
- [ ] Receive Debashree's URL/XAI and matching evidence.
- [ ] Confirm current Flutter/Android release test results.
- [ ] Confirm which revised MVP features passed acceptance.
- [ ] Confirm the final Android APK demonstration version.
- [ ] Review all AI-performance and novelty claims.
- [ ] Review all team roles and details.
- [ ] Ensure no simulated SMS warnings are presented as genuine.
- [ ] Confirm official partner names and logos.
- [ ] Obtain final team approval.

## 13. Final Presentation Decision

The final hackathon PPT will prioritize verified workflows:

- Firebase authentication.
- QR scanning and QR URL analysis.
- Manual URL analysis.
- Manual Email analysis.
- Explainable warning indicators.
- Independent official verification.
- User-controlled actions.

The automatic SMS notification-listener feature will not be demonstrated or described as a successfully working release feature.

The full-featured APK installation limitation may be stated when relevant.

The November 15 consent/history interface will be described only as a prototype unless further verified integration is completed.

## 14. Documentation and Schedule

**November 15:** Official template mapped and content outline documented.

**November 16:** Draft technical and Odisha-impact material.

**November 17:** Review technical evidence and near-final slide content.

**November 18:** Complete release acceptance, obtain factual approvals and freeze supporting content.

**After November 18 tasks:** Populate and finalize the PowerPoint using the approved content and genuine evidence.

**November 19:** Submission only, according to the Revised MVP Plan.

## 15. Completion Status

**Official PPT template identified:** COMPLETE

**Official nine-slide structure reviewed:** COMPLETE

**Drusti AI content mapped to the template:** COMPLETE

**PPT content documentation prepared:** COMPLETE

**Actual slide editing:** DEFERRED

**Final model metrics and technical signoffs:** PENDING

**Final PPT export and approval:** PENDING

**Final submission:** NOT YET COMPLETED
