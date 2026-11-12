# Drusti AI — MVP Code Style and Team Conventions
Version: 1.0 | Optimize for readable beginner-friendly changes and fast review

## 1. General rules
Read existing source/docs before editing; reuse code; keep single-purpose functions; prefer small PRs; explain non-obvious security decisions in comments. No premature microservices, unnecessary packages or broad rewrites.

## 2. Team branch ownership
| Branch | Owner | Main scope |
|---|---|---|
| `app-frontend` | Pratikshya | `mobile/` Flutter/Dart, Android Kotlin, Firebase Auth UI, QR and screens |
| `app-backend` | Srusti | `backend/`, `docs/API_CONTRACT.md`, auth, aggregation, verification |
| `ai-sh` | Shakti | `ai/sms/`, synthetic messages/localization, SMS/email text model |
| `ai-de` | Debashree | `ai/url/`, URL extraction, evidence rules and tests |
Only Pratikshya creates the single Flutter `mobile/` project. Nobody commits directly to `main`; send PR for review; AI module output shape is approved by Srusti before integration.

## 3. Naming conventions
- Dart files: `snake_case.dart`; classes/widgets `UpperCamelCase`; variables and functions `lowerCamelCase`; constants project-consistent.
- Python modules/functions/variables: `snake_case`; classes `PascalCase`; public analysis functions `analyze_text`, `analyze_url`, `extract_urls`.
- Kotlin types `PascalCase`, functions/properties `camelCase`, constants `UPPER_SNAKE_CASE`.
- API routes lowercase path `/api/analyze/text`, `/api/analyze/url`, `/api/verification`; JSON fields `snake_case`.
- Markdown docs uppercase established file names; test modules `test_*.py`.

## 4. Formatting and validation
- Flutter: `dart format .`, `flutter analyze`, `flutter test`, and `flutter build apk` when environment permits.
- Python: `python -m pytest`. Prefer consistent formatting; optional Ruff/Black only if configured collectively, do not silently add new dependency.
- Android/Kotlin: use IDE formatting and test on real Android; do not assume unit tests prove notification listener behavior.
- Backend startup/deploy commands must match actual backend entry point; don't assume `main:app` if project differs.

## 5. Module interface rules
- Kotlin listener handles permission, package filtering, local heuristic and OS warning; no unapproved network activity in callback.
- Flutter UI consumes API client/service functions rather than embedding HTTP calls in every widget.
- Backend verifies auth and routes validated input to detectors; AI module functions do not read Firebase or edit app UI.
- Detector `signals` and `reasons` must reflect actual checks; never fill dummy risk while claiming ML ran.
- QR web URL input reuses existing URL endpoint; no duplicated detector.
- Reusable localized strings live in structured localization assets, with review/English fallback.

## 6. Error handling and logging
- Handle network errors, malformed URLs, missing notification text, refused permissions, expired Firebase tokens and server timeouts explicitly.
- API errors produce proper HTTP errors; UI displays 'Unable to assess' where appropriate.
- Never log tokens, passwords, raw SMS, pasted email or sensitive URL query strings.
- Show user-facing concise error without raw exception text.

## 7. Git conventions
Commits **must begin with month/day**, e.g.:
```bash
git add <reviewed-files>
git commit -m "Nov 11: Add Flutter navigation and login screens"
git push -u origin app-frontend
```
Use correct date on subsequent days (`Nov 12:`, `Nov 13:`, `Nov 14:`). Don't commit `.env`, private Firebase JSON, `.venv/`, generated caches or unlicensed heavy datasets. Each working day create `docs/<name>/day-N.md` with completed, proof, blockers, next steps, approval needed. Include commit screenshot in daily report; a report without valid screenshot is not verified completion.

## 8. Change review
Before PR: inspect `git diff`, run relevant tests, confirm no unrelated files or secrets changed, sync API docs if wire shapes changed, and mention test proof. Srusti reviews AI/backend module changes; Pratikshya verifies Flutter/Android physical-device behavior.
