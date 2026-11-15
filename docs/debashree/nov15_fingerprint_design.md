
# Nov 15 — Cross-Channel Fingerprint Reference

Owner: Debashree Behera
Branch: ai-de
Date: November 15, 2026

## Goal
Identify repeat encounters with the same normalized
URL hostname across supported channels.

## Reference Algorithm
HMAC-SHA-256 of a normalized HTTP/HTTPS hostname.

## Host Normalization
- Validate using the existing URL parser.
- Normalize hostname case.
- Remove allowed trailing hostname dots.
- Convert supported IDN hostnames to ASCII.
- Compare exact hostnames, not complete URLs.
- Reject unsupported or malformed URLs.
- Reject userinfo-bearing URLs for matching.

## Test Evidence
- Cross-channel reference tests: 15 passed.
- Full project test suite: 139 passed.

## Privacy Requirements
- Explicit user opt-in before history is retained.
- Per-device secret generated using a secure RNG.
- Secret protected by OS-backed secure storage.
- No real secret committed to GitHub.
- No raw SMS or email message retention.
- Clear-history must remove stored records.
- Opt-out must stop recording new matches.
- No server-side history by default.

## Matching Scope
SMS URL, QR-decoded URL and manually pasted URL.

A same-host match does not prove coordinated fraud.

## Current Implementation Boundary
Python reference functions and synthetic tests only.

The mobile consent screen, secure key storage,
persistent history and clear-history integration
are separate tasks requiring team integration.

## Public Suffix Limitation
This reference compares full normalized hostnames.
It does not derive or authenticate registrable domains.

A maintained Public Suffix List solution must be
considered before registrable-domain matching.
