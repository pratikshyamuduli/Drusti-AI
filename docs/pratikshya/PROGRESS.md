# Drusti AI — November 13 Development Progress Report

**Date:** November 13, 2026  
**Name:** Pratikshya Muduli  
**Role:** Team Lead, Flutter Frontend and Android Integration  
**GitHub Branch:** `app-frontend`  
**Repository:** https://github.com/pratikshyamuduli/Drusti-AI

## 1. Development Objectives

The November 13 frontend work focused on integrating the Flutter application with the authenticated FastAPI backend, verifying shared analysis responses, preparing normal user-facing URL/email/QR workflows, and reviewing user safety and reporting interfaces.

## 2. Completed Work

1. Continued integration of the Flutter frontend with the deployed HTTPS FastAPI backend.
2. Verified Firebase-authenticated access to the protected backend verification endpoint.
3. Tested a synthetic suspicious SMS through the live text analysis API and received HTTP 200.
4. Tested a synthetic URL through the live URL analysis API and received HTTP 200.
5. Verified all six required backend response fields for both tested analysis requests.
6. Confirmed correct Flutter response parsing and display for the tested SMS and URL results.
7. Reviewed the five-tab Flutter application and the user-facing analysis workflow.
8. Prepared normal Link, Email, Safety Center, language, privacy and feedback acceptance tests.
9. Prepared QR test cases but deferred actual QR camera and QR URL analysis testing.
10. Reviewed existing Android notification-listener integration and maintained the full-featured application configuration.

## 3. Verified Test Results

**Live SMS analysis**
- HTTP: 200
- Risk: High
- Scam type: `credential_theft`
- Signals: OTP request, KYC account threat and urgency
- Flutter parsing/display: PASS

**Live URL analysis**
- HTTP: 200
- Risk: Medium
- Scam type: `unknown`
- Signal: Credential/urgency-related URL language
- Flutter parsing/display: PASS

**Protected verification**
- HTTP: 200

**Six-field contract**
- PASS for the tested SMS and manual URL responses.

## 4. Pending Tests

- Real QR camera scanning.
- QR URL and non-URL analysis.
- Camera permission-denial behavior.
- Final normal user-facing URL and Email acceptance where not already recorded.
- Final Safety Center, feedback, English/Odia and accessibility acceptance where not already recorded.
- Automatic SMS warning from readable notifications on a physical device.
- Physical-device release APK installation.

## 5. Blockers

Google Messages notification-content redaction has prevented conclusive verification of automatic SMS warning behavior on the emulator.

Google Play Protect has blocked installation of the release APK on a Samsung phone. The installation issue is tracked separately from the successful backend API integration.

QR scanning was intentionally postponed and will not be represented as completed.

## 6. Security and Privacy

- Backend analysis requests use authenticated Firebase access.
- Test examples use synthetic content.
- No Firebase ID tokens, signing passwords, private keystores or real SMS contents are included in project documentation.
- Suspicious URLs must not be opened automatically.
- Errors must not be presented as proof that content is safe.

## 7. Documentation and Testing Evidence

- `docs/pratikshya/TESTING.md`
- `docs/pratikshya/day-3.md`
- `docs/pratikshya/nov13_test_results.txt`
- `docs/pratikshya/nov13_flutter_analyze.txt`
- `docs/pratikshya/nov13_flutter_test.txt`

## 8. Next Work

1. Complete deferred QR camera and URL-analysis tests.
2. Finish any remaining normal user-facing acceptance tests.
3. Continue investigating Android physical-device installation restrictions.
4. Validate automatic SMS alerts where readable notifications are available.
5. Complete final release acceptance and team handoff.

## 9. Overall Status

**November 13 development: partially completed and documented.**

Authenticated live SMS/URL API integration and Flutter result handling have been verified. QR and remaining Android acceptance tests are deferred or pending. The Day 3 development progress can be committed to GitHub without making unsupported full-completion claims.

---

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

---

# Drusti AI — November 15 Daily Development Report

**Date:** November 15, 2026  
**Name:** Pratikshya Muduli  
**Role:** Team Lead — Flutter Frontend and Android Integration  
**GitHub Branch:** `app-frontend`  
**Plan:** Drusti AI Final Revised MVP Execution Plan — Day 1  
**Documentation Updated:** November 18, 2026

---

## 1. Today's Assigned Tasks

1. Investigate signed APK installation, Android permissions, QR camera and SMS notification-access behavior.
2. Develop a consent-based Previously Analyzed Domain UI prototype with opt-in, opt-out and clear-history functionality.
3. Review the official Odisha AI Hackathon presentation template and prepare a slide-content outline.
4. Plan the three-minute demonstration storyline.
5. Participate in the separate 30-minute team meeting.
6. Document completed development, testing results and remaining limitations.
7. Commit completed work to the `app-frontend` branch.

## 2. Tasks Completed

### A. Android APK and Notification Diagnostics

1. Reviewed the full-featured signed Android APK containing the notification-listener service.
2. Confirmed that the original `DrustiNotificationListener` implementation remains preserved in the project.
3. Verified that the packaged full-featured APK contains the notification-listener declaration and `BIND_NOTIFICATION_LISTENER_SERVICE`.
4. Reviewed the Google Play Protect installation blocker encountered on the Samsung Android phone.
5. Identified the temporary signed APK without the notification listener as the successfully installed demonstration build.
6. Reviewed previously confirmed Samsung Firebase authentication, navigation and QR acceptance results.
7. Verified Android notification-listener service initialization and connection using emulator logcat.
8. Documented the limitation caused by Google Messages redacting notification content.
9. Confirmed that automatic Drusti AI SMS fraud-warning functionality was not successfully demonstrated.

**Result:** APK diagnostics completed with documented installation and automatic-notification limitations.

### B. Flutter Domain Matching UI Prototype

Created:

`mobile/lib/screens/domain_history_preview_screen.dart`

Updated:

`mobile/lib/screens/home_screen.dart`

Implemented:

1. A new Domain Matching Preview screen.
2. A Settings navigation button to access the prototype.
3. An opt-in consent toggle, OFF by default.
4. A disabled synthetic example action until consent is provided.
5. User-initiated insertion of the synthetic domain `example.com`.
6. A Previously Analyzed Domains preview list.
7. A Clear Preview History button.
8. Automatic clearing of session examples when consent is disabled.
9. Automatic session reset when the preview screen is closed and reopened.
10. Clear privacy and prototype limitations.

The implementation uses Flutter in-memory state and does not introduce persistent storage, actual cross-channel matching or cryptographic fingerprinting.

**Result:** Domain Matching UI Prototype implemented successfully.

### C. Domain Matching UI Prototype Testing

Completed 10 functional and quality checks on the Android emulator.

| No. | Test | Result |
|---|---|---|
| 1 | Prototype screen opens from Settings | PASS |
| 2 | Consent toggle starts OFF | PASS |
| 3 | Add example button disabled without consent | PASS |
| 4 | Enabling consent allows adding example.com | PASS |
| 5 | Example domain appears only after explicit action | PASS |
| 6 | Clear history removes the example | PASS |
| 7 | Turning consent OFF clears the list | PASS |
| 8 | Closing and reopening discards session data | PASS |
| 9 | All five existing navigation tabs work | PASS |
| 10 | Flutter analyze reports no issues | PASS |

**Test Summary:**

- Total tests: 10
- Passed: 10
- Failed: 0
- Pending: 0
- Flutter static analysis: PASS

All 10 checks passed as confirmed through manual functional testing and Flutter static analysis.

These are prototype acceptance checks, not a claim that automated unit tests or real cross-channel matching tests passed.

### D. Official Hackathon PPT Planning

1. Obtained the official `Odisha_AI_Hackathon_Idea_Pitchdeck_Template_White_Theme.pptx`.
2. Reviewed its nine-slide structure and organizer instructions.
3. Mapped Drusti AI's problem, solution, AI model, outcomes, Odisha relevance and team information to the official sections.
4. Prepared content emphasizing verified application workflows and evidence-based claims.
5. Documented the final presentation decision to exclude automatic SMS notification monitoring and system-level fraud alerts from the list of demonstrated working features.
6. Prepared the slide-outline documentation at:

`docs/pratikshya/nov15_ppt_outline.md`

**Result:** Official PPT content planning completed.

**Actual PowerPoint preparation:** Deferred until after completing November 18 tasks.

### E. Team Meeting

Participated in the separate 30-minute team meeting.

**Status:** COMPLETED.

### F. Deferred Tasks

The following tasks were intentionally postponed until after completing November 18 tasks:

1. Final three-minute demo storyboard.
2. Actual PowerPoint slide preparation.
3. Final team evidence-request message.
4. Final presentation and video preparation.

These are not marked as completed.

## 3. Android APK Testing Summary

| Test | Result |
|---|---|
| Full-featured signed APK generated | PASS |
| Full APK notification-listener declaration | PRESENT |
| Full APK Samsung installation | BLOCKED previously |
| Temporary listener-free APK signature | PASS |
| Temporary APK Samsung installation | PASS |
| Firebase sign-in on Samsung | PASS |
| Home and main navigation on Samsung | PASS |
| QR camera scanning on Samsung | PASS |
| QR URL decoding and analysis | PASS |
| QR non-web content handling | PASS |
| QR analysis consent enforcement | PASS |
| Emulator notification-listener connection | PASS |
| Automatic Drusti AI SMS fraud warning | NOT VERIFIED |

### Full-Featured APK SHA-256

`A8A60E938EF8C94760A2ED600ED3C9BC2D502FC039D210E6A7648342DB55BEE8`

### Temporary APK SHA-256

`999F07A068E809328F532AF68B4FF31D3C3E9B54A416815124C24421DD6391D1`

## 4. Subsequent Release Investigation — November 18

Following the original November 15 diagnostic work:

1. Verified the packaged notification-listener declaration.
2. Submitted the full-featured APK to VirusTotal.
3. Recorded 0/67 security vendor detections.
4. Submitted an official Google Play Protect appeal.
5. Received the confirmation message: "Your email has been sent."

**Appeal approval:** NOT CONFIRMED.

**Full APK installation unblocked:** NOT CONFIRMED.

These actions were performed after November 15 and are recorded separately to preserve accurate execution dates.

## 5. Security and Privacy Considerations

1. The original SMS notification-listener implementation was preserved.
2. No additional direct SMS inbox permissions were introduced for the prototype.
3. No real SMS or email data is stored in the domain-history prototype.
4. The prototype uses synthetic data only.
5. Domain-history consent is disabled by default.
6. Opt-out and clear-history actions remove in-memory examples.
7. No persistent cryptographic fingerprints are generated.
8. No Firebase ID tokens or signing passwords were included in the documentation.
9. No attempt was made to bypass Google Play Protect.

## 6. Known Limitations

1. Full-featured APK installation remains restricted by previously observed Google Play Protect blocking.
2. Automatic SMS fraud warnings have not been verified end to end.
3. Google Messages may redact notification content.
4. The new domain-history interface is a UI prototype only.
5. Real cross-channel matching is not implemented by the prototype.
6. Persistent HMAC-SHA-256 fingerprint storage is not implemented by the prototype.
7. Full Odia interface localization remains incomplete in the previously tested application.
8. The final PPT and demonstration video remain pending.

## 7. November 15 Work Status

| Task | Status |
|---|---|
| APK stabilization and diagnosis | COMPLETED WITH DOCUMENTED BLOCKERS |
| Domain Matching UI implementation | COMPLETED |
| Settings integration | COMPLETED |
| Prototype testing | 10/10 PASS |
| Flutter analyze | PASS |
| Official PPT template review | COMPLETED |
| PPT outline documentation | COMPLETED |
| Team meeting | COMPLETED |
| Actual PPT preparation | DEFERRED |
| Three-minute demo storyboard | DEFERRED |
| Team evidence request | DEFERRED |

## 8. Tasks Pending

1. Implement approved real domain matching and privacy controls.
2. Complete secure fingerprint integration only if approved key management is available.
3. Integrate reviewed Odia scam-risk analysis outputs.
4. Improve user-approved feedback categories and actions.
5. Continue full-featured Android APK installation investigation.
6. Verify automatic SMS warnings if a supported test configuration becomes available.
7. Complete remaining final integration and release acceptance tests.
8. Prepare the PPT and demo storyboard after November 18 tasks, as decided by the team.

## 9. Next Day's Tasks — November 16

- [ ] Connect approved opt-in local matching to QR/manual URL workflows.
- [ ] Review secure fingerprint storage and privacy requirements.
- [ ] Connect reviewed Odia risk-analysis output.
- [ ] Improve user-approved feedback functionality.
- [ ] Continue frontend integration testing.
- [ ] Prepare technical/model PPT material for later finalization.


## 10. Conclusion

November 15 work included Android APK diagnostics, successful development of the consent-based Domain Matching UI Prototype, completion of all 10 prototype acceptance checks, Flutter static-analysis verification and official hackathon PPT planning.

The domain-history prototype provides a user-controlled consent and in-memory history preview, while persistent fingerprinting and actual cross-channel matching remain future integration tasks.

The full-featured Android APK installation blocker and automatic SMS warning limitations remain documented.

The video storyboard and final PPT preparation were intentionally deferred until after November 18 tasks.

The completed November 15 code and documentation are ready for GitHub review and commit.

---


---

# Drusti AI — November 16 Development Progress Report

**Date:** November 16, 2026  
**Name:** Pratikshya Muduli  
**Role:** Team Lead, Flutter Frontend and Android Integration  
**GitHub Branch:** `app-frontend`

## 1. Development Objectives

The November 16 work focused on extending the consent-based domain-matching prototype, integrating manual URL and QR hostname observations, reviewing Odia analysis result handling, improving voluntary feedback and validating frontend privacy controls.

## 2. Completed Work

### A. Consent-Based Domain Matching

1. Extended the earlier domain-history UI prototype to support actual hostnames from successful user-initiated manual URL and QR URL analyses.
2. Implemented exact-hostname matching between supported input sources.
3. Maintained explicit consent, disabled by default.
4. Prevented hostname history collection without consent.
5. Supported clearing temporary matching history.
6. Cleared matching history when consent was disabled.
7. Excluded non-web QR content from hostname history.
8. Displayed matching information conservatively without claiming confirmed scam-campaign relationships.

The matching history remains temporary and in-memory. No persistent HMAC-SHA-256 fingerprint database was implemented.

### B. Odia Analysis Result Integration

1. Verified that the Flutter result screen renders Odia section headings.
2. Tested a synthetic suspicious Odia-script email containing a URL.
3. Observed a medium-concern result with URL-related warning indicators.
4. Tested a harmless synthetic Odia-script school announcement.
5. Observed an `unable_to_assess` result without an unsupported high-risk warning.
6. Confirmed that reasons, signals, safe actions and limitations were displayed.

The Odia analysis remains conservative and rule-based. Full Odia translation of detailed explanations is not implemented.

### C. Voluntary Feedback Improvements

1. Added structured feedback categories:
   - Incorrect detection
   - Missed scam
   - App problem
   - Suggestion
2. Included an optional details field with a 500-character limit.
3. Required explicit confirmation before preparing an email draft.
4. Implemented user-initiated email draft preparation.
5. Kept recipient selection and final sending under user control.
6. Avoided automatically attaching analyzed messages, scanned URLs or private content.

The feedback feature does not automatically submit data to the backend.

## 3. Testing Summary

The A01–A12 temporary domain-matching acceptance tests were completed and reported as follows:

- Total tests: 12
- Passed: 12
- Failed: 0

Coverage included consent handling, manual URL recording, QR hostname matching, different-hostname separation, history clearing, opt-out, non-web QR handling and six-field API response compatibility.

Additional Android result-flow observations:

- Suspicious Odia-script email with embedded URL: Medium concern
- Harmless Odia-script email: Unable to assess
- Unsupported high-risk warning for harmless message: Not observed

The detailed A01–A12 matrix is recorded in `TESTING.md`.

Testing was completed during subsequent Android verification on November 19, 2026, rather than being represented as exclusively executed on November 16.

## 4. Security and Privacy

1. Domain matching requires explicit user consent.
2. Consent is OFF by default.
3. History contains normalized hostnames and source labels, not complete messages or URLs.
4. History remains in application memory.
5. Clear-history and opt-out controls remove the temporary records.
6. QR destinations are not automatically opened.
7. Feedback is prepared as an email draft rather than automatically transmitted.
8. Firebase ID tokens and private credentials are not included in test documentation.

## 5. Limitations and Deferred Work

1. Persistent HMAC-SHA-256 scam fingerprint storage is not implemented.
2. Exact-hostname matching is only an observed correlation, not proof of a shared fraud campaign.
3. Automatic SMS notification fraud warnings remain unverified end to end.
4. Full-featured APK installation was previously blocked by Google Play Protect.
5. Complete Odia localization and real-world Odia fraud-detection validation remain incomplete.
6. Final presentation and demo preparation remain separate tasks.

## 6. Conclusion

November 16 frontend development extended Drusti AI's consent-based domain matching, integrated conservative Odia analysis result handling and improved user-controlled feedback.

The subsequent Android acceptance results reported 12/12 passing A01–A12 cases. The implementation preserves privacy boundaries and documents unfinished persistent fingerprinting, notification monitoring and localization capabilities.

**November 16 development and reported acceptance testing: COMPLETED.**

---

# November 17, 2026 — Frontend Development and Acceptance Report

**Date:** November 17, 2026  
**Name:** Pratikshya Muduli  
**Role:** Team Lead — Flutter Frontend and Android Integration  
**GitHub Branch:** `app-frontend`  
**Project:** Drusti AI

## 1. Development Objectives

Complete the assigned Flutter frontend acceptance tests, verify authenticated analysis workflows, review user-facing safety and feedback features, and document remaining Android notification limitations.

## 2. Completed Work

The following frontend workflows were tested:

1. Five-tab application navigation.
2. Firebase sign-out and verified sign-in.
3. Protected backend verification.
4. Authenticated URL and SMS analysis APIs.
5. Manual URL consent, analysis and invalid URL handling.
6. QR URL scanning, non-web QR handling and cancellation.
7. Temporary domain matching, consent, opt-out and history clearing.
8. Suspicious and harmless English email analysis.
9. Suspicious and harmless Odia result flows.
10. Feedback categories, confirmation and feedback draft preparation.
11. Official verification and reporting links.
12. Offline API failure and recovery.
13. Temporary matching state clearing after sign-out.
14. Larger-text accessibility smoke testing.

## 3. November 17 Test Summary

- Total test IDs: 21
- Passed: 20
- Blocked / Not Verified: 1

The detailed test matrix is recorded in `docs/pratikshya/TESTING.md`.

## 4. Android Notification Limitation

**N17-03 — Automatic SMS notification warning: BLOCKED / NOT VERIFIED**

Automatic SMS warning functionality remains unverified. The successful manual SMS analysis API and Android notification-listener infrastructure must not be treated as proof of successful automatic notification-based fraud warnings.

The previously observed Google Messages notification-content redaction and the installation restriction affecting the full-featured APK remain relevant limitations.

## 5. Feedback and Offline Error Handling

The November 17 feedback acceptance test covered feedback category selection, confirmation and draft preparation.

Subsequent feedback improvements include a fixed recipient target, revised email content, a privacy note and support for selecting up to five images. These additional changes require their own final device verification and are not included in the N17-16 test claim.

The offline workflow was reported as passing. A later test screenshot showed an authentication/session message where a network-specific message was expected. The proposed error-message correction requires a fresh test before being considered verified.

## 6. Remaining Limitations

1. Automatic SMS notification warning remains blocked / unverified.
2. Latest offline authentication-network error wording requires retesting.
3. Feedback image attachment and final sharing behavior require separate verification.
4. Full-featured APK installation and notification behavior must be evaluated separately from the temporary listener-free build.

## 7. November 17 Status

**Frontend acceptance: 20 PASS; 1 BLOCKED / NOT VERIFIED.**

The November 17 frontend acceptance results have been recorded. Automatic SMS notification warning functionality is not claimed as completed. Follow-up verification remains necessary for the separately identified feedback and offline-message improvements.