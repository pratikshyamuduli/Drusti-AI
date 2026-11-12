# Drusti AI — MVP AI Coding Agent Instructions
Version: 1.0 | Active scope: Nov 11–14, 2026 ONLY

## 1. Mission
You are working on **Drusti AI**, the Android fraud-awareness MVP for Odisha. Tagline: **Your digital eyes against fraud.** Follow the uploaded Drusti AI Plan and Feature List's Nov 11–14 scope. November 15 is final submission only; do not propose new MVP scope or implementation for that day.

## 2. Before coding (mandatory)
1. Read `docs/PRD.md`, `docs/DESIGN_SYSTEM.md`, `docs/UX_FLOWS.md`, `docs/ARCHITECTURE.md`, `docs/DATABASE.md`, `docs/API.md`, `docs/SECURITY.md`, `docs/CODE_STYLE.md`, `docs/TESTING.md`, and **existing** `docs/API_CONTRACT.md`.
2. Inspect existing repository files and current branch. Do not invent file names, functions, API field names or Firebase config values.
3. If a document conflicts with the implemented `API_CONTRACT.md`, explain the conflict and request team lead/Srusti approval before changing the wire contract.
4. Summarize affected files, dependencies, API/data/security changes, tests and a minimal plan for nontrivial tasks. Never alter unrelated code.

## 3. Absolute MVP scope boundaries
- Automatically monitor only **eligible readable notifications posted by selected supported SMS apps with explicit Android notification access**. Not the full SMS inbox, other apps or WhatsApp.
- Kotlin performs immediate local rule-based warnings; remote Python ML/URL analysis requires network and authenticated backend. **Never call the Kotlin heuristic an offline trained ML model.**
- QR scanning, pasted URLs and pasted emails are user-triggered. No automatic email inbox scanning.
- URL QR uses `/api/analyze/url`, not an invented QR endpoint. Non-URL/UPI QR is not certified safe.
- Use only approved existing response fields `risk_level`, `scam_type`, `signals`, `reasons`, `safe_actions`, `limitations`.
- `low` does NOT mean safe; on inability/error show `unable_to_assess`.
- Never invent threat evidence, metrics, official domains, translations, deployed URLs, support emails, account IDs or secrets.
- Do not add roadmap FUTURE features. Focus on P0 → P1 → P2 order as in PRD.

## 4. Brand rules
Use **Aurora × Ocean Fusion** exactly as defined in `docs/DESIGN_SYSTEM.md`. Brand colors: Deep Ocean `#0B2838`, Emerald `#10B981`, Turquoise `#14B8A6`, Electric Cyan `#22D3EE`, Ice Mint `#CCFBF1`. Logo gradient Emerald → Turquoise → Electric Cyan. Red `#DC2626` only for high-concern alerts; separate amber `#D97706`, green `#059669`, gray `#64748B` semantics. Support light/dark mode and readable Odia/English.

## 5. Security prohibitions
Never print/persist raw user messages by default, silently upload personal content, browse suspected links, auto-open QR destinations, attach sensitive content to feedback drafts, bypass Firebase email verification or ship Firebase Admin private keys to Android/repo. Validate protected endpoints on server with Firebase ID token and sensible limits/rate limiting.

## 6. Ownership and collaboration
- Pratikshya: `app-frontend`, Flutter UI/Firebase client/Kotlin/QR/feedback.
- Srusti: `app-backend`, FastAPI/auth/API contract/aggregator/official directory.
- Shakti: `ai-sh`, SMS/email model/rules, localization/QR fixtures.
- Debashree: `ai-de`, URL detector/XAI/URL extraction.
Do not edit another member's owned module without review/coordination. Work on assigned branch, open PR to `main`, and request appropriate review. Never work directly on `main`.

## 7. Implementation workflow
1. Verify current branch and inspect relevant source/docs.
2. Write minimal changes, keeping API compatibility and existing behavior.
3. Add/update test cases, including wrong-input, permissions, network, high/low/unknown concerns.
4. Run relevant commands (`python -m pytest`, `flutter analyze`, `flutter test`, build/run on physical phone as applicable).
5. Inspect `git diff` and ensure no `.env`, service-account JSON, tokens, private phone messages or unlicensed data.
6. Update changed documentation and post review-ready PR. Use dated Git messages such as `Nov 11: Add SMS notification permission screen`.
7. At end provide **files changed, tests actually run and results, known limits, documentation changes, screenshots/PR evidence, remaining blockers**. Do not claim tests or screenshots not performed.

## 8. Acceptance and failure rules
Feature done only after functionality visible/tested, relevant tests pass, security/privacy rules respected, docs updated, PR/commit evidence supplied and correct owner review. If a model or API is not integrated, clearly label placeholder/not available. Distinguish planned features from verified functioning features. When requirements conflict, do not silently guess. For unresolved choices that do not block work, use conservative documented defaults and mark them as proposals needing owner approval.
