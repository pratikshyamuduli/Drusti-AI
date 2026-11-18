# Drusti AI — November 14 Release Checklist

**Owner:** Pratikshya Muduli
**Branch:** `app-frontend`
**Historical task date:** November 14, 2026
**Evidence updated through:** November 18, 2026

## A. Source and Signing

- [x] Flutter application configured
- [x] Release signing keystore created
- [x] Keystore path issue corrected
- [x] Signed release APK generated
- [x] APK v2 signature previously verified
- [x] Full-featured APK contains notification-listener declaration
- [x] Original Android notification-listener source restored
- [x] Temporary release overlay removed
- [x] Full-featured APK SHA-256 recorded
- [x] Temporary APK SHA-256 recorded
- [ ] Latest full APK signature verification log saved

## B. Physical-Device Installation

- [x] Temporary listener-free APK installed on Samsung
- [x] Firebase login tested on Samsung
- [x] Home screen tested on Samsung
- [x] Main navigation tested on Samsung
- [x] Temporary APK QR camera tested on Samsung
- [ ] Full-featured APK installed without Play Protect block
- [ ] Full-featured APK Notification Access verified on Samsung
- [ ] Automatic SMS warning verified on physical Samsung device

## C. QR Feature

- [x] QR camera scanning — PASS
- [x] Website URL decoding — PASS
- [x] Website URL identification — PASS
- [x] QR URL analysis result displayed — PASS
- [x] QR reason and safe-action display — PASS
- [x] Non-web QR content decoded — PASS
- [x] Non-web QR content handled safely — PASS
- [x] Consent enforcement — PASS

## D. Firebase and Navigation

- [x] Firebase sign-in — PASS
- [x] Home navigation — PASS
- [x] Link navigation — PASS
- [x] Email navigation — PASS
- [x] Settings navigation — PASS

## E. Link and Email

- [x] Normal Link result display — PASS
- [x] Link risk/reason/safe-action display — PASS
- [x] Invalid URL rejection result confirmed
- [x] Normal Email result display — PASS
- [x] Email OTP/urgency warning signals displayed
- [x] Embedded URL-specific reason displayed
- [x] Controlled email with/without URL comparison completed
- [x] Empty Email submission behavior confirmed

## F. Safety, Feedback and Localization

- [x] Safety Center interface displayed
- [x] Official verification directory displayed
- [x] Reporting shortcuts and 1930 guidance displayed
- [x] All external official links tested
- [x] Feedback launches email application
- [x] User-controlled feedback sending verified
- [ ] False Alarm / Missed Scam / App Problem categories implemented
- [x] English interface displayed
- [x] Odia language selection available
- [ ] Full Odia interface translation completed
- [ ] Odia-script scam analysis verified through frontend
- [ ] Final accessibility acceptance completed

## G. SMS Notification Monitoring

- [x] Warning channel registration — PASS
- [x] Notification-listener service creation — PASS
- [x] Notification-listener connection — PASS
- [x] Google Messages callbacks received
- [x] Redacted content detected and skipped
- [ ] Readable SMS notification analyzed successfully
- [ ] Separate Drusti AI automatic fraud warning observed
- [ ] Warning tap/navigation tested
- [ ] Physical-device automatic warning accepted

## H. Flutter QA

- [x] Flutter static analysis — PASS
- [x] `No issues found!` output saved
- [ ] Flutter automated test result confirmed
- [ ] Fresh APK signature log saved
- [ ] Final debug build result recorded
- [ ] Final release build installed on target device

## I. Play Protect Review

- [x] Original installation block recorded
- [x] Full APK uploaded to VirusTotal
- [x] VirusTotal 0/67 detections recorded
- [x] Official Google Play Protect appeal submitted
- [x] Google appeal confirmation observed
- [ ] Play Protect appeal approval confirmed
- [ ] Full-featured APK successfully installed after review

## J. Presentation and Submission

- [ ] Final official-template PPT approved
- [ ] Final abstract approved
- [ ] Technical document reviewed
- [ ] Genuine demo video exported and confirmed at most 3 minutes
- [ ] Final APK/demo limitations disclosed
- [ ] Team signoffs recorded
- [ ] Submission files and backups frozen

## K. GitHub

- [x] November 14 documentation reviewed
- [x] No secrets staged
- [ ] November 14 commit created
- [ ] Changes pushed to `app-frontend`
- [ ] Commit SHA recorded
- [ ] Team handoff completed

## Release Decision

**Temporary listener-free APK:** Accepted for the specific tested Samsung demonstration workflows.

**Full-featured APK:** NO-GO for unrestricted public distribution based on existing Play Protect and SMS-warning acceptance evidence.

A passing diagnostic build must not be represented as proof that the complete SMS-monitoring app has passed release acceptance.
