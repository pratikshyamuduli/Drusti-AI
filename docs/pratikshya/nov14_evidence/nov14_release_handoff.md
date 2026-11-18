# Drusti AI — November 14 Frontend Release Handoff

**Owner:** Pratikshya Muduli  
**Branch:** `app-frontend`  
**Evidence through:** November 18, 2026

## Demonstrated Successfully

- Signed temporary APK installed on a physical Samsung Android phone.
- Firebase sign-in and main tab navigation passed on Samsung.
- QR camera scanning, URL decoding, non-web QR handling, result display and analysis consent passed on Samsung.
- Normal manual Link analysis result displayed on the emulator.
- Normal Email analysis displayed text and embedded-link indicators on the emulator.
- Safety Center displayed official verification and reporting resources.
- Android notification listener received Google Messages callbacks.
- Flutter static analysis returned no issues.

## Release Limitations

- Full-featured APK containing the notification listener was previously blocked by Google Play Protect.
- An official Play Protect appeal was submitted on November 18, 2026; approval is not confirmed.
- Automatic Drusti AI warning was not observed when Google Messages notification content was redacted.
- Full Odia UI localization is incomplete.
- Feedback categories are not yet implemented.
- Some acceptance checks remain unverified and are tracked in `TESTING.md`.

## APK Identification

**Full-featured APK SHA-256:**

`A8A60E938EF8C94760A2ED600ED3C9BC2D502FC039D210E6A7648342DB55BEE8`

**Temporary listener-free APK SHA-256:**

`999F07A068E809328F532AF68B4FF31D3C3E9B54A416815124C24421DD6391D1`

## Revised MVP Release Decision

The temporary APK is the currently verified physical-device demonstration build for the tested non-notification features.

The full-featured APK is not yet accepted for unrestricted distribution.

The final hackathon PPT and video must distinguish verified features, implemented-but-unverified behavior and incomplete or deferred functionality.

## Integration Coordination

- Srusti: Backend/security and integration approval.
- Shakti: SMS/email/Odia model evidence.
- Debashree: URL/XAI, lookalike and cross-channel evidence.
- Pratikshya: Flutter APK, physical-device demonstration, official PPT, final video and release approval.

Do not merge unreviewed branches or make unsupported model-accuracy claims.

## Handoff Status

November 14 development evidence is ready for review after the latest automated test and signature logs are recorded.

Final full-featured release approval remains pending.
