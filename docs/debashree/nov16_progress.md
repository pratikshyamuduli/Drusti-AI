
## Full Project Regression Testing

**Date:** November 16, 2026

**Owner:** Debashree Behera

**Branch:** ai-de

**Command executed:**
`python -m pytest -q --ignore=docs`

**Actual Result:**
152 passed

**Status:** PASS

**Observation:**
The full project regression test completed
successfully with 152 passing tests.

No test failures were reported.

This verifies that the existing project tests
covered by this execution remain passing.

**Previous Baseline:** 139 passed

**Current Result:** 152 passed

**Increase:** 13 additional passing tests.

# Drusti AI — November 16 Progress

Name: Debashree Behera
Role: URL Detection, XAI and Cross-Channel Matching
Branch: ai-de

## 1. Full Project Regression Testing
Command: python -m pytest -q --ignore=docs
Result: 152 passed
Status: PASS

## 2. Hostname Hardening Tests
Test file: tests/test_hostname_hardening_nov16.py

Initial result: 35 passed, 1 failed (XPASS strict).
Correction: Removed obsolete xfail marker.

Final result: 36 passed.
Status: PASS

## Lookalike Hardening Tests

Date: November 16, 2026

Test file:
tests/test_lookalike_hardening_nov16.py

Command:
python -m pytest tests/test_lookalike_hardening_nov16.py -q

Result:
14 passed

Status: PASS


## Combined November 16 Regression Tests

**Date:** November 16, 2026

**Command executed:**

`python -m pytest tests/test_hostname_hardening_nov16.py tests/test_lookalike_hardening_nov16.py tests/test_qr_manual_xai_nov16.py -q`

**Actual Result:** 69 passed

**Status:** PASS

**Observation:** All three November 16 test files passed successfully.

## Six-Field API Contract Verification

**Actual Result:** PASS

**Status:** PASS

## Latest Full Project Regression Testing

**Date:** November 16, 2026

**Command executed:**

`python -m pytest -q --ignore=docs`

**Earlier Result:** 152 passed

**Latest Result:** 221 passed

**Additional Passing Tests:** 69

**Status:** PASS

**Observation:** The latest full pytest regression completed successfully with 221 passing tests and no reported failures.

## Test Result Log

**File:**

`docs/debashree/nov16_test_results.txt`

**Command executed:**

`python -m pytest -q --ignore=docs 2>&1 | Tee-Object -FilePath .\docs\debashree\nov16_test_results.txt`

**Latest Result:** 221 passed

**Status:** PASS