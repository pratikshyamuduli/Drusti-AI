# Drusti AI — November 15 Abstract Contribution

**Owner:** Debashree Behera
**Area:** URL Detection, QR Compatibility, Explainable AI and Cross-Channel Intelligence

### URL and QR Fraud Analysis

Drusti AI incorporates a rule-based URL detection module that analyzes structural characteristics of web links without opening suspicious websites. The module evaluates indicators such as numeric IP addresses, unusual hostname structures, encoded characters and credential-related URL terms. The same detection logic supports manually submitted links, links extracted from SMS and email content, and URL payloads decoded from QR codes. Each analysis produces a risk classification, observable warning signals, understandable explanations, recommended precautions and explicit limitations.

### Cross-Channel Scam Intelligence

The revised MVP extends this foundation with a limited cross-channel matching approach. By normalizing URL hostnames, the system can identify repeated encounters with the same destination across supported channels, subject to user consent. A reference implementation uses HMAC-SHA-256 to demonstrate keyed hostname fingerprinting. Production use requires secure per-device key management, appropriate local storage and user-controlled history deletion. These capabilities remain subject to implementation and integration verification before being claimed as completed app features.

### Lookalike Domain Detection

A conservative lookalike-domain reference compares URL hostnames against approved reference domains to recognize potentially misleading domain structures. The design distinguishes exact hosts and genuine subdomains from URLs that merely include an official-looking domain string within another destination. Synthetic tests support safe evaluation without accessing potentially harmful websites.

### Limitations

Drusti AI's URL analysis identifies warning indicators rather than proving that a website is fraudulent. It does not authenticate website ownership, inspect live webpage content or guarantee that a low-risk result is safe. A repeated hostname does not by itself establish a coordinated scam campaign. The system therefore emphasizes explainability, cautious interpretations and independent verification through trusted official sources.