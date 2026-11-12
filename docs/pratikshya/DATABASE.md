# Drusti AI — MVP Data Model and Storage
Version: 1.0 | Design principle: collect and retain the minimum necessary

## 1. What storage actually exists in the MVP design
**Identity:** Firebase Authentication manages email/password identity, verified-email state and password recovery. Do not invent a custom SQL `users` table.
**Application data:** the MVP plan does **not** require Firestore, Realtime Database, PostgreSQL, or persistent scam-analysis history. No database of SMS, email or URLs is planned by default.
**Config:** curated official verification directory can be versioned as a backend JSON/static module with independently verified names, domains and checked-on dates; it need not be a database collection.
**ML assets:** small trained models/rules are read-only project artifacts, not user records; document dataset provenance separately.

## 2. Logical entities, NOT mandatory database tables
| Entity | Source | Fields / rules |
|---|---|---|
| Authenticated user | Firebase Auth | `uid` (Firebase-generated), email, email-verified flag; no plaintext password collection |
| Analysis request (ephemeral) | API memory | source + text/subject/sender or URL; validate input sizes; do not persist by default |
| Analysis response (ephemeral) | API memory | risk_level, scam_type, signals, reasons, safe_actions, limitations |
| Official verification entry | Curated static config | name, official_url, purpose, checked_on; only after independent verification |
| Feedback draft | Device email composer | user-selected category, optional user-written description; user reviews before sending; no app-side feedback record required |

## 3. Validation and field naming
Wire fields use `snake_case` matching `docs/API_CONTRACT.md`. `risk_level` enum: `low`, `medium`, `high`, `unable_to_assess`. Source enums: `sms|email` for text; `manual|sms|qr|email` for URL. Email `sender` is user-provided and unverified.
Limits from existing backend contract: `text` <= 5000 chars, `subject` <= 300, `sender` <= 320, URL <= 2048. Backend additionally enforces request size.

## 4. Data retention and user rights
- Do not store raw SMS notifications, manually pasted emails or URL histories by default.
- Never log message bodies, bearer tokens, service account credentials, or personal test data.
- Temporary in-memory processing is allowed only for the active requested analysis; minimize lifetimes.
- Firebase Authentication retains account-related data under the configured provider/project policies. Any account deletion feature or retention claim beyond project-defined behavior requires explicit implementation and documentation; do not promise unsupported controls.
- Data samples committed to repo must be synthetic or approved, sanitized and correctly attributed; large external corpora remain outside Git unless licensing allows redistribution.

## 5. Security model
- API validates Firebase ID token and verified email server-side before protected work.
- Firebase service account/private keys are server-only and excluded from version control.
- Do not create a public Firestore rule set because none is required. If persistence is added later, define strict per-user access rules and update this document first.
- Official directory is read-only for end users. Backend owner curates/updates it.

## 6. Schema / migrations / seeds
**Current MVP schema migrations: none** unless an actual storage layer is approved. Do not create arbitrary tables/collections. Suggested demo seed contents: synthetic SMS/email and `.example` URLs in `data/`, plus a small official-links directory after manual verification.

## 7. Future change procedure
A decision to add Firestore/SQL or store scan history requires explicit team approval, documented purpose, retention and deletion policy, authentication/authorization rules, tests and updates to `ARCHITECTURE.md`, `SECURITY.md`, `API.md` and this file. Do not introduce persistence to 'make it production-ready' during this MVP.
