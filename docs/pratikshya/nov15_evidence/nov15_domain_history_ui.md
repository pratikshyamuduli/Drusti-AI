# Drusti AI — November 15 Domain Matching UI Prototype

**Developer:** Pratikshya Muduli  
**Branch:** `app-frontend`  
**Task Date:** November 15, 2026  
**Feature Area:** Cross-Channel Scam Intelligence Lite and Privacy-Preserving Fingerprinting  
**Status:** UI PROTOTYPE COMPLETED — 10/10 TESTS PASSED

## 1. Objective

Implement a Flutter UI prototype demonstrating explicit consent for optional domain-history functionality.

The prototype prepares the user-facing interface for future consented cross-channel matching while preserving privacy and avoiding unapproved data retention.

This is the November 15 Day 1 prototype assignment in the Revised MVP Plan.

## 2. Implemented Flutter Files

### New File

`mobile/lib/screens/domain_history_preview_screen.dart`

This file introduces the `DomainHistoryPreviewScreen` StatefulWidget.

### Updated File

`mobile/lib/screens/home_screen.dart`

The Settings tab includes navigation to the Domain Matching Preview screen.

The existing Home, Link, QR, Email and Settings tabs remain available.

## 3. Implemented UI Features

1. Domain Matching Preview screen accessible from Settings.
2. Consent toggle initially disabled.
3. Synthetic domain insertion disabled until consent is enabled.
4. User-controlled opt-in switch.
5. Synthetic `example.com` entry.
6. Previously analyzed domain preview list.
7. Clear Preview History button.
8. Automatic session-data clearing when consent is disabled.
9. Session-only data lifecycle.
10. Explicit prototype and privacy limitations.

## 4. Technical Implementation

The prototype uses Flutter StatefulWidget state management.

The consent state is represented by an in-memory Boolean.

The synthetic example domain list is maintained in widget memory.

The screen does not automatically receive or retain results from real SMS, QR, Link or Email analysis.

The screen does not use persistent device storage.

No backend changes were required.

No additional Flutter dependencies were required.

## 5. Privacy Design

The prototype follows these privacy principles:

- Opt-out by default.
- Explicit opt-in required for the synthetic example.
- No real suspicious-message content collected.
- No real SMS history read.
- No raw email body retained.
- No automatic saving of QR or manual URLs.
- No persistent history database.
- No fingerprint generated.
- No unkeyed SHA-256 presented as privacy-preserving storage.
- Clear-history control removes displayed examples.
- Disabling consent clears the in-memory examples.
- Closing and reopening the screen starts a new empty session.

## 6. Functional Test Results

**Environment:** Android emulator  
**Test type:** Manual Flutter functional acceptance  
**Total tests:** 10

| No. | Test | Result |
|---|---|---|
| 1 | Prototype screen opens from Settings | PASS |
| 2 | Consent toggle starts OFF | PASS |
| 3 | Add example button disabled without consent | PASS |
| 4 | Enabling consent allows adding example.com | PASS |
| 5 | Example appears only after explicit action | PASS |
| 6 | Clear history removes example | PASS |
| 7 | Turning consent OFF clears the list | PASS |
| 8 | Closing and reopening discards session data | PASS |
| 9 | Existing Home, Link, QR, Email and Settings navigation works | PASS |
| 10 | Flutter analyze reports no issues | PASS |

## 7. Test Summary

- Tests executed: 10
- Tests passed: 10
- Tests failed: 0
- Tests pending: 0
- Functional acceptance: PASS
- Flutter static analysis: PASS
- Screenshots: Not required

These results were manually verified by the developer.

## 8. Behavior Verified

### Default State

The screen opens with consent disabled.

The user cannot add a synthetic example until consent is enabled.

### Opt-In

Enabling consent allows the user to add an example domain.

The example does not appear automatically.

### Previously Analyzed Domain Preview

Tapping Add Synthetic Example displays:

`example.com`

The interface labels the entry as synthetic example content.

### Clear History

Tapping Clear Preview History removes the example.

The list returns to an empty state.

### Opt-Out

Disabling consent clears all examples from the session.

Re-enabling consent does not restore deleted entries.

### Session Reset

Closing and reopening the screen does not restore previous example data.

### Navigation Regression

All five existing application navigation tabs continue to work.

## 9. Implementation Boundaries

This is a Flutter UI prototype only.

The following capabilities are NOT implemented by this prototype:

- Real cross-channel domain matching.
- SMS-to-QR domain correlation.
- QR-to-manual URL matching.
- Persistent local history.
- HMAC-SHA-256 fingerprint generation.
- Android Keystore-backed secret management.
- Production privacy-preserving fingerprint storage.
- Automatic suspicious-domain collection.

Passing the prototype tests does not imply that these production features have passed integration testing.

## 10. Revised MVP Integration Dependencies

Before implementing real matching, the team requires:

1. Debashree's reviewed hostname-normalization logic.
2. Srusti's approved integration contract.
3. Explicit user consent for actual scan processing and local storage.
4. A reviewed secure key-management design.
5. Same-host and different-host test cases.
6. Opt-out enforcement.
7. Clear-history deletion verification.
8. No raw SMS retention by default.

If secure storage is unavailable, the revised plan permits carefully disclosed temporary in-session matching rather than claiming persistent privacy-preserving fingerprinting.

## 11. API Compatibility

The existing analysis response must retain the six required fields:

- `risk_level`
- `scam_type`
- `signals`
- `reasons`
- `safe_actions`
- `limitations`

The UI prototype does not modify the existing API contract.

## 12. November 15 Completion Status

**Flutter UI prototype:** COMPLETE

**Functional testing:** 10/10 PASS

**Flutter analyze:** PASS

**Existing navigation:** PASS

**Persistent secure fingerprinting:** NOT IMPLEMENTED

**Real cross-channel matching:** NOT IMPLEMENTED

**Next scheduled work:** November 16 integration, after technical approval.

## 13. Conclusion

The November 15 Domain Matching UI Prototype was implemented and tested successfully.

It demonstrates the intended consent, in-memory example-history, opt-out and clear-history interactions without collecting real user data.

The prototype establishes a frontend foundation for subsequent reviewed cross-channel integration while keeping unfinished secure-storage functionality clearly identified.
