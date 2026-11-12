# Drusti AI — MVP Design System
Version: 1.0 | Brand direction: **Aurora × Ocean Fusion** | Light + Dark modes

## 1. Brand and principles
**Name:** Drusti AI / `drusti.ai` (brand display only; domain ownership not assumed). **Tagline:** Your digital eyes against fraud.
Identity: Trustworthy · Protective · Intelligent · Modern · Accessible.
Design priorities: clarity before decoration; calm default surfaces; accessible typography; consistent spacing; show evidence and safe action; do not use color alone to communicate risk.
**Logo:** vibrant **Emerald → Turquoise → Electric Cyan** gradient. Deep Ocean anchors wordmark. No red in the brand/marketing palette; red is exclusively for serious alerts.

## 2. Permanent brand palette
| Token | Hex | Use |
|---|---|---|
| Deep Ocean | `#0B2838` | Main dark brand color / headings |
| Emerald | `#10B981` | Brand accent / logo |
| Turquoise | `#14B8A6` | Supporting actions / logo |
| Electric Cyan | `#22D3EE` | AI scan visuals / logo |
| Ice Mint | `#CCFBF1` | Soft highlights / selected backgrounds |

## 3. Light mode exact tokens
| UI role | Hex |
|---|---|
| Background | `#F4FAFA` |
| Card/surface | `#FFFFFF` |
| Heading/primary text | `#0B2838` |
| Secondary text | `#476572` |
| Primary button | `#0F766E` |
| Primary button text | `#FFFFFF` |
| Secondary button background | `#CCFBF1` |
| Secondary button text | `#0B544E` |
| Icons/active nav | `#0F766E` |
| Borders/dividers | `#D8E8E8` |
| Input background | `#FFFFFF` |
| Focus indicator | `#087E8B` |

## 4. Dark mode exact tokens
| UI role | Hex |
|---|---|
| Background | `#071D29` |
| Card/surface | `#123544` |
| Elevated surface | `#184454` |
| Heading/primary text | `#F1FAFB` |
| Secondary text | `#B5D5DB` |
| Primary button | `#14B8A6` |
| Primary button text | `#062D30` |
| Secondary button background | `#174950` |
| Secondary button text | `#CCFBF1` |
| Icons/active nav | `#5EEAD4` |
| Borders/dividers | `#315460` |
| Input background | `#123544` |
| Focus indicator | `#22D3EE` |

## 5. Semantic risk colors, never used as core brand accents
| State | Hex | Required displayed text |
|---|---|---|
| High concern | `#DC2626` | **High concern** — strong indicators observed |
| Medium concern | `#D97706` | **Medium concern** — suspicious indicators observed |
| Low concern | `#059669` | **Low concern** — no strong indicators observed; **not a guarantee of safety** |
| Unable to assess | `#64748B` | **Unable to assess** — unavailable or inconclusive |
Each risk card must show a readable label, evidence/reasons, limitations and next action. Never render only a colored dot or imply a model probability.

## 6. Typography (proposed implementation defaults, not previously fixed by team)
Use a legible Android-compatible sans for English, such as Roboto; use an available Odia-capable font (e.g., Noto Sans Oriya) with font asset/license verification and fallback. Do not force an English-only typeface onto Odia glyphs.
Suggested scalable type tokens: headline 28sp/700, title 22sp/700, section 18sp/600, body 16sp/400, helper 14sp/400, tiny 12sp only for nonessential detail. Respect OS text scaling. Test Odia clipping and long strings.

## 7. Layout and components (proposed consistent rules)
- Base spacing scale: 4, 8, 12, 16, 24, 32, 48 px. Standard screen gutter 16px; large surfaces 20–24px internal padding.
- Radius: small 8px, inputs 12px, cards 16px, pill 999px. Soft shadows only when needed; dark surfaces can use borders rather than glows.
- Primary CTA: full-width on narrow phones, 48px minimum height, correct contrast, meaningful label (e.g. 'Analyze link').
- Secondary CTA: reserved mint/teal surfaces; danger action uses risk red only when justified.
- Inputs: clear label, helper text, keyboard type, error text, visible focus ring. Do not paste content to network without clear user action/consent.
- Cards: consistent radius and horizontal padding. Risk card displays risk label, two lists (`Observed` and `Limitations`) and safe-action CTA.
- Loading: inline progress + 'Analyzing…'; disable repeat request; no fake completed result.
- Empty: helpful how-to guidance. Error: nontechnical message + retry where safe. Offline: 'Detailed analysis unavailable right now'.
- Icons: consistent Material icons or one project-selected outline library; icons are supplemental to labels.
- Theme toggle: System / Light / Dark; do not change brand/semantic mapping between modes.
- Main navigation: Home, Check Link, Scan QR, Check Email, Settings. Settings links: language, permissions, help, privacy, reports, feedback, about and logout.

## 8. Screens and responsive behavior
Phone-first layouts that support common Android widths and portrait. Allow scrolling and keyboard avoidance; avoid fixed pixel heights for text. Tablet may use bounded max-width centered surfaces. Ensure camera scanner is not hidden behind system overlays.

## 9. Accessibility and content
- Target at least WCAG AA contrast for normal text (4.5:1) where applicable; test all specified color pairs; adjust derived semantic text/background pairings if necessary without changing official base tokens.
- Adequate touch sizes (at least ~48 logical px), logical focus order, screen-reader labels, OS font scale, no color-only status.
- Keep Indian financial safety messages calm and explicit: 'Possible warning signs', never 'Definitely fraud'.
- Odia warning strings must be team-reviewed; if unavailable show English fallback, not fabricated translation.

## 10. Example UI copy
Home: `Protection ready` only if appropriate permissions and app state are actually confirmed; otherwise `Set up SMS warning access`.
Headline: `Your digital eyes against fraud.`
Risk: `High concern` / `What we observed` / `What we cannot verify` / `What to do next`.
Footnote: `A low-concern result does not guarantee a message or website is safe.`
