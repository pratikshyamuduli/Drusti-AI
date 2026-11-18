# Drusti AI — November 14 Development Progress Report

**Date:** November 14, 2026  
**Documentation finalized from testing recorded through:** November 18, 2026  
**Name:** Pratikshya Muduli  
**Role:** Team Lead, Flutter Frontend & Android Integration  
**GitHub Branch:** `app-frontend`  
**Repository:** https://github.com/pratikshyamuduli/Drusti-AI

## 1. Assigned Tasks

1. Perform Android physical-device smoke testing.
2. Verify Firebase authentication and the main Flutter navigation.
3. Test automatic SMS monitoring and system-warning behavior.
4. Validate user-facing URL, QR and Email analysis.
5. Review Safety Center, independent verification, feedback, English/Odia and accessibility.
6. Create and verify a signed Android release APK.
7. Prepare the hackathon presentation, abstract and demonstration.
8. Document accurate test evidence, identify limitations and commit completed development.

## 2. Completed Android Release Work

1. Created an Android release signing keystore.
2. Configured Gradle release signing for Drusti AI.
3. Resolved a malformed Windows keystore path that previously caused release-build failure.
4. Successfully built a signed release APK.
5. Previously verified APK Signature Scheme v2 and one signer.
6. Inspected the Android APK manifest and permissions.
7. Confirmed that the full-featured APK contains `DrustiNotificationListener`.
8. Confirmed that the inspected APK does not request direct `READ_SMS` or `RECEIVE_SMS` permissions.
9. Preserved the original notification-listener Kotlin implementation and restored Android manifest registration.
10. Prepared and tested a temporary release APK without notification-listener registration.

## 3. Physical Samsung Installation Results

**Full-featured APK:**

- Notification listener: Present
- Installation: Previously blocked by Google Play Protect
- Physical-device automatic SMS monitoring: Not verified

**Temporary listener-free APK:**

- Signature: PASS
- Samsung installation: PASS
- Firebase sign-in: PASS
- Home screen: PASS
- Home navigation: PASS
- Link tab navigation: PASS
- Email tab navigation: PASS
- Settings navigation: PASS
- Automatic SMS monitoring: Disabled in this build

The temporary APK demonstrates that Drusti AI's non-notification features can install and run on the Samsung test device.

It does not demonstrate successful installation of the full-featured SMS-monitoring APK.

## 4. QR Camera and Analysis Testing

Successfully tested the QR workflow on the Samsung Android phone using the temporary signed release APK.

**Website QR test:**

- Test URL: `https://example.com/verify`
- QR camera scanning: PASS
- URL decoding: PASS
- Website URL identification: PASS
- QR analysis result display: PASS
- Observed risk: Medium concern
- Scam type: `unknown`
- Signal: `credential_or_urgency_words`
- Reasons, safe actions and limitations displayed: PASS

**Non-web QR test:**

- Test content: `DRUSTI-AI-QR-TEST`
- QR decoding: PASS
- Non-web content identification: PASS
- Non-web content safely excluded from website URL assessment: PASS

**Consent:**

- Explicit QR URL analysis consent: PASS
- Analysis blocked when consent was not selected: PASS

**QR acceptance status: PASS for the tested physical-device workflow.**

## 5. Firebase Authentication and Navigation

Successfully verified on the Samsung phone:

1. Firebase sign-in — PASS
2. Home navigation — PASS
3. Link navigation — PASS
4. Email navigation — PASS
5. Settings navigation — PASS

All five confirmed authentication/navigation checks passed.

## 6. Normal Link Analysis

Successfully displayed the normal user-facing Link analysis result on the Android emulator.

- Risk: Medium concern
- Scam type: `unknown`
- Signal: `credential_or_urgency_words`
- Observed reasons: PASS
- Safe actions: PASS
- Limitations: PASS

Invalid URL rejection: Not yet confirmed.

## 7. Normal Email Analysis

Successfully displayed the normal user-facing Email analysis result on the Android emulator.

- Risk: High concern
- Scam type: `credential_theft`
- OTP request signal: PASS
- Urgency pressure signal: PASS
- URL-specific signal: PASS
- Observed reasons: PASS
- Suggested safe actions: PASS
- Limitations: PASS

The result identified an embedded link and displayed a URL-specific warning signal.

The internal URL detector invocation and controlled with/without-link comparison were not independently verified.

## 8. Safety and Independent Verification

Successfully verified the Safety and Verification interface on the emulator.

Displayed resources:

- National Cyber Crime Reporting Portal
- Reserve Bank of India Complaint Management System
- National Cyber Crime reporting shortcut
- Sanchar Saathi / Chakshu
- 1930 cyber-fraud helpline guidance

The independent verification guidance and official directory were displayed successfully.

Individual external-link opening behavior remains to be confirmed.

## 9. Feedback

The existing feedback feature opens an email application.

- Feedback entry point: PASS
- Email application launch: PASS
- Separate incorrect-detection categories: Not implemented
- User-controlled sending and privacy behavior: Not yet fully confirmed

The revised MVP requires explicit user approval before feedback is sent.

## 10. English/Odia Localization

Tested the language selector in Settings.

- English interface: PASS
- Odia language option: PASS
- Odia selection state: PASS
- Full Settings translation: Incomplete
- Detailed Odia explanation translation: English fallback displayed
- Odia-script fraud classification through frontend: Not tested in this session

The app currently provides partial Odia localization. Full Odia interface translation should not be claimed as completed.

## 11. Android SMS Listener Testing

**Test execution date:** November 18, 2026

The original full-featured app was tested on the Android emulator.

Confirmed:

- Notification warning channel registration: PASS
- Listener service creation: PASS
- Listener connection: PASS
- Google Messages callback reception: PASS
- Ongoing notification filtering: PASS
- Protected-content redaction detection: PASS
- Protected-content safe skipping: PASS

Observed:

- Google Messages notification appeared.
- Notification content was redacted.
- A separate Drusti AI automatic fraud-warning notification did not appear.

**Automatic SMS warning: NOT VERIFIED**

The notification-listener infrastructure works, but readable SMS content was unavailable in the tested Google Messages notifications.

## 12. Previously Verified Backend Integration

Authenticated SMS analysis:

- HTTP 200
- High risk
- Scam type `credential_theft`
- Six-field response contract PASS

Authenticated URL analysis:

- HTTP 200
- Medium risk
- Six-field response contract PASS

Protected backend verification:

- HTTP 200 in previous testing

These API results do not prove that automatic Android notification-based SMS warnings have passed.

## 13. Flutter Validation

Confirmed:

- `flutter analyze`: PASS
- Output: `No issues found! (ran in 1.2s)`

Automated test result:

- November 14 `flutter_test.txt` output not yet confirmed
- Specific `day3_analysis_result_test.dart` file absent at the checked path

Fresh release-signature evidence:

- Previous verification passed
- Later attempt failed because `$apksigner` was not initialized in PowerShell
- Repeat and save the correct command output before marking the latest check complete

## 14. Google Play Protect Appeal

**Appeal submitted:** November 18, 2026

- Full-featured APK SHA-256 verified
- Notification-listener declaration verified
- VirusTotal analysis: 0/67 detections
- Google appeal submitted successfully
- Confirmation shown: "Your email has been sent"

Appeal decision: Not confirmed.

The full-featured APK's unrestricted installation issue remains unresolved.

## 15. Verified APK File Hashes

**Full-featured APK:**

`A8A60E938EF8C94760A2ED600ED3C9BC2D502FC039D210E6A7648342DB55BEE8`

**Temporary listener-free APK:**

`999F07A068E809328F532AF68B4FF31D3C3E9B54A416815124C24421DD6391D1`

These are APK file hashes, not Firebase signing-certificate fingerprints.

## 16. Pending Work and Limitations

1. Full-featured APK installation approval.
2. Automatic SMS fraud warning on supported readable notifications.
3. Complete Odia UI localization.
4. Feedback categorization and final user-controlled sending verification.
5. External-link verification for all Safety Center resources.
6. Invalid URL rejection test.
7. Email embedded-link controlled comparison.
8. Final automated Flutter test evidence.
9. Final PPT, demo video and submission freeze evidence.

QR camera and analysis acceptance, previously pending, has now been completed on the temporary Samsung build.

## 17. Revised MVP Alignment

The current Revised MVP Plan requires:

- Explainable risk reasons and safe actions.
- Independent official verification.
- Conservative Odia scam analysis.
- Consented cross-channel domain matching with privacy controls.
- User-approved correction feedback.
- Secure API integration.
- Genuine Android APK testing and demo evidence.

The November 14 carryover work establishes progress toward these requirements but does not prove that every revised feature has been implemented or accepted.

Optional UPI preview, local education cards and voice/deepfake detection are not claimed as completed.

## 18. Final November 14 Status

**Development progress: Documented and ready for Git review after final evidence checks.**

Completed milestones include signed APK preparation, real-device installation of the listener-free build, Firebase/navigation testing, QR camera acceptance, normal URL/Email result display and Play Protect appeal submission.

The full-featured APK remains subject to Play Protect installation restrictions, and automatic Android SMS warning acceptance remains unverified.

All remaining issues are documented rather than presented as completed.
