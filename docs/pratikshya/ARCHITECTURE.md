# Drusti AI — MVP Architecture
Version: 1.0 | Mobile: Android / Flutter + Kotlin | Backend: Python FastAPI

## 1. Architecture pattern
Small modular client/server prototype in a **single GitHub repository**, separate Flutter Android client, native Kotlin notification service, authenticated FastAPI backend and modular Python detectors. Not microservices. No production-scale infrastructure is promised.

## 2. Stack and responsibilities
| Layer | Tool | Responsible |
|---|---|---|
| UI | Flutter/Dart | Pratikshya (`app-frontend`) |
| Native Android alerts | Kotlin `NotificationListenerService`, notifications | Pratikshya |
| Authentication | Firebase Authentication email/password and verified ID tokens | Pratikshya client, Srusti backend |
| Camera QR | `mobile_scanner`; URL checks reuse endpoint | Pratikshya, QR fixtures Shakti |
| HTTP and links | Flutter `http`, `url_launcher` | Pratikshya |
| API | Python FastAPI/Pydantic, Firebase Admin, rate limiting | Srusti (`app-backend`) |
| SMS/email detector | scikit-learn TF-IDF + Logistic Regression, curated rules | Shakti (`ai-sh`) |
| URL/XAI | Python URL parser and lexical evidence rules | Debashree (`ai-de`) |
| Official links | Srusti-curated records with last verified date | Srusti |
| Hosting | HTTPS deployment, e.g. Render | Srusti; actual URL pending |

## 3. System diagram
```mermaid
flowchart TD
  A[Android user] --> B[Flutter app]
  C[Supported SMS app notification] --> D[Kotlin notification listener]
  D --> E[Local suspicious-message rules]
  E --> F[Android warning notification]
  F --> B
  B --> G[Firebase sign-in and verified ID token]
  G --> H[Authenticated FastAPI]
  B --> H
  H --> I[Shakti text and email cues]
  H --> J[Debashree URL and link evidence]
  H --> K[Curated official verification directory]
  I --> H
  J --> H
  K --> H
  H --> B
```

## 4. Repo organization
```text
Drusti-AI/
├── mobile/                 # One Flutter Android app, includes Kotlin native service
├── backend/                # FastAPI app, tests, requirements
├── ai/
│   ├── sms/                # Shakti models, rules, tests
│   └── url/                # Debashree parsing, extraction, XAI, tests
├── data/                   # Only approved synthetic/test fixtures + source register
├── docs/                   # Project contracts and decisions
│   ├── API_CONTRACT.md     # Already started by backend; authority for wire shapes
│   ├── pratikshya/
│   ├── srusti/
│   ├── shakti/
│   └── debashree/
└── submission/             # Final exported release/demo files; avoid raw datasets
```
Structure is the plan's target, not a claim that all directories already exist in `main`.

## 5. Data flows
**SMS:** eligible notification posted → Kotlin listener (permission and package filter) → immediate *local heuristic* → if elevated, Android warning → user opens app → authenticated FastAPI text request; if URL present, URL detector reused → risk/evidence and official next steps. No universal background monitoring and no guarantee of wake/lock-screen display.
**Manual URL:** paste → validate → bearer Firebase token → `/api/analyze/url` → Debashree lexical signals → result.
**QR:** user scans → decode → HTTP(S) URL uses same URL endpoint; non-URL is not called phishing/safe.
**Email:** manual subject/body/sender → `/api/analyze/text` with `source=email` → text detector + extracted URLs via URL detector → combined documented result.
**Verification:** authenticated `/api/verification` → curated official services; follow URL only on user tap.
**Feedback:** user-confirmed device mail draft; no feedback database or automatic retraining.

## 6. Source-of-truth dependencies
- HTTP schema: `docs/API_CONTRACT.md` on `app-backend`, approved changes propagated to `docs/API.md`.
- Risk colors/components: `docs/DESIGN_SYSTEM.md`.
- No Flutter widgets directly call Firebase Admin or inspect Python model artifacts; call approved API.
- Local Kotlin heuristic does not present itself as remote Python inference or calibrated probability.
- `analyze_text(text, source, subject="")` owned by Shakti; `analyze_url(url)` and `extract_urls(text)` owned by Debashree; adapter compatibility coordinated with Srusti.
- No AI module changes wire-format keys without backend and frontend coordination.

## 7. Failure behavior
- No permission/readable notification → report monitoring limitation; manual flows remain available.
- Offline → local heuristic may warn, but no fabricated remote analysis.
- Unavailable/unverified Firebase auth → fail closed for protected API routes.
- Backend timeout/503/429 → `unable_to_assess` UI with retry guidance.
- Broken official directory → hide unverified destination; do not substitute guessed bank URLs.
- Invalid/non-HTTP QR/URL → not assessed as a website URL.

## 8. Constraints and technical decisions
- Four-day deadline favors clear modules and portable rules over complex infrastructure.
- Avoid saving raw messages and datasets in cloud logs or app storage by default.
- Do not fetch or render suspicious destination pages during URL detection.
- Pin dependencies and document exact model/rule version and test metrics at release.
- Final Android build must be demonstrated on a physical device.

## 9. Known unknowns
Flutter application ID, Android minSdk, Firebase project ID, HTTPS base URL, and final official service entries require actual setup/verification and must not be guessed in code.
