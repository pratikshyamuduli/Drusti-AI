# Drusti AI — MVP Security and Privacy Requirements
Version: 1.0 | Rules apply from Day 1; unfinished controls must be reported as unfinished

## 1. Authentication and authorization
- Firebase Authentication email/password, email verification, reset, signout, client-side cooldown.
- Every protected FastAPI endpoint verifies valid Firebase ID token **and verified email on server**.
- `GET /health` public. `POST /api/analyze/text`, `POST /api/analyze/url`, `GET /api/verification` protected per existing Nov 11 contract.
- No admin-facing user management in MVP; official directory maintained by approved backend team, not modified by app users.

## 2. Permission transparency
- Notification access: user must explicitly grant Android notification-listener access via system settings after reading clear explanation. Filter only supported/default SMS package(s). Never claim access to all SMS history or WhatsApp.
- Android `POST_NOTIFICATIONS` when required for Drusti's warning alerts; check result, no silent bypass.
- Camera permission only for user-initiated QR scanning. No auto-reading screen, calls, app messages or mic.
- Denied/revoked access is a supported state with explanation and manual alternatives.

## 3. Privacy and consent
- Content from a notification can include personal information. Explain whether/when it will be sent for remote analysis; obtain appropriate user consent and don't transmit beyond authorized scope.
- Do not log raw SMS/email text, pasted URLs with secret query parameters, bearer IDs, credentials, Firebase tokens or private phone/account numbers.
- Do not persist user scan history by default; no automatic user-submitted training data.
- Use only synthetic messages and reserved `.example` URLs for demo. Mask private notifications in presentation screenshots.
- Error reporting should contain generic failure code/context, never raw supplied content.

## 4. URL/QR safety
- URL detection is *lexical/offline parsing on backend*: never open pages, follow redirects, resolve malicious hosts, execute scripts or download suspected files.
- QR scanning never automatically opens a decoded URL, deep link or UPI URI.
- If payload is not a supported HTTP(S) link, explain 'Not assessed as a website URL', not 'safe'.
- Official-domain comparisons only after independent curation; absence from a list is not proof of fraud. Validate hostnames rather than naive suffix matching.

## 5. Backend input and abuse protection
- Enforce strict Pydantic types, enums and limits from `API_CONTRACT.md` (text 5000, subject 300, sender 320, URL 2048), and appropriate request-body cap.
- Rate-limit protected analysis; record actual threshold in implementation/tests, do not assume a number in docs.
- Restrict CORS to actual allowed clients/origins as applicable; avoid `*` with credentials.
- Server validation is required even if Flutter also validates.
- Serve backend over HTTPS in phone demo; avoid shipping private Firebase Admin credentials in mobile build.
- Return 401, 403, 413, 422, 429, 503 appropriately as documented; avoid stack traces/internal details to end user.

## 6. Secret management
- Never commit `.env`, service-account JSON, refresh tokens or private API keys.
- Backend secrets in protected environment config or provider secret storage.
- Flutter Firebase public configuration is not a server credential; still limit access with Firebase project rules/settings.
- Maintain `.env.example` with placeholder names only; do not place real secret values in project docs or logs.
- If leaked, revoke/rotate immediately and treat as a release blocker.

## 7. ML safety and claim discipline
- TF-IDF spam/ham labels do not prove 'fraud'; synthetic Odia data do not prove Odia real-world accuracy.
- Distinguish Kotlin immediate heuristics from Python trained model/rules.
- Low concern never guarantees safety; `unable_to_assess` must remain available for missing content, errors or unsupported links.
- Don't invent sender authentication (SPF/DKIM) for manually pasted email; don't assert real-world site reputation from URL-only checks.

## 8. Feedback and verified official destinations
- Mistake/contact feedback creates a draft email only. User reviews and chooses send; do not automatically attach scan contents.
- Only publish independently verified official links in directory; include `checked_on` and purpose. Cybercrime portal and Sanchar Saathi are different functions.
- Avoid automatically launching user-supplied suspicious URLs.

## 9. Security release checklist
- [ ] Missing/invalid bearer token rejects protected calls
- [ ] Unverified email rejects protected calls
- [ ] Input-size and invalid-source tests pass
- [ ] Rate limit present and tested
- [ ] Device permission denied/revoked flows verified
- [ ] No raw messages/tokens in logs or Git history
- [ ] No automatic QR/URL opening
- [ ] Offline/503 never displays 'Safe'
- [ ] HTTPS base URL and Firebase credentials correctly separated
- [ ] Real-phone notification filtering and repeat suppression tested
- [ ] Official directory entries independently checked
- [ ] User-approved feedback email draft tested
