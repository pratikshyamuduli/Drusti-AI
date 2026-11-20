# Drusti AI — November 18 Final URL/XAI QA Report

**Name:** Debashree Behera
**Branch:** ai-de
**Reporting Date:** November 18, 2026
**Role:** URL Detection, URL Analysis, Explainable AI (XAI) & Cross-Channel Integration

## 1. Objective

To verify the existing URL detection and explainable AI implementation against the agreed API response contract and record the regression testing results.

## 2. API Contract Verification

The official API contract was shared by Srusti from the `app-backend` branch.

The agreed URL analysis endpoint is:

`POST /api/analyze/url`

The six required response fields are:

1. `risk_level`
2. `scam_type`
3. `signals`
4. `reasons`
5. `safe_actions`
6. `limitations`

Approved risk-level values:

- `low`
- `medium`
- `high`
- `unable_to_assess`

## 3. Local URL Detector Verification

**File inspected:** `ai/url/url_detector.py`

**Function:** `analyze_url(url)`

Verified that the implementation constructs exactly six required response fields.

The local runtime test used:

`https://example.test/`

Actual results:

- Exactly six response fields: PASS
- Risk level: `low`
- Approved risk-level validation: PASS
- All six response field types: PASS

The sender-domain mismatch integration in `ai/url/link_analysis.py` was also inspected. It adds a machine-readable signal, a human-readable explanation and an associated limitation.

## 4. Regression Testing

### A. Full Project Regression Test

**Command executed:**

```powershell
python -m pytest -q --ignore=docs
```

**Environment:**
- Python: 3.12.10
- Pytest: 9.2.0
- Virtual environment: `.venv`

**Actual result:**
- Passed: 232
- Failed: 0

The documentation directory was excluded because older `.txt` test-result files caused UTF-8 decoding errors during pytest collection.

No documentation files were deleted or modified.

**Status: PASS**

### B. URL Detector Runtime Verification

**Actual results:**
- Function signature: `analyze_url(url)`
- Exactly six response fields: True
- Risk level: `low`
- Risk allowed: True

**Field types:**

| Field | Type |
|---|---|
| risk_level | str |
| scam_type | str |
| signals | list |
| reasons | list |
| safe_actions | list |
| limitations | str |

**Status: PASS**

### C. Risk-Level Source Verification

The inspected source code contains all four approved risk-level values:

- `low`
- `medium`
- `high`
- `unable_to_assess`

**Status:** Source-level verification completed.

## 5. QR and Cross-Channel Compatibility

Existing QR/manual XAI tests and cross-channel reference implementation were identified during source inspection.

Separate end-to-end integration results are not claimed in this report without corresponding test evidence.

**Status:** Further integration verification pending.

## 6. Known Limitations

- A low-risk result does not guarantee that a website is safe.
- URL indicators do not independently prove fraud.
- Sender-domain mismatch is an unverified clue, not proof of email spoofing.
- Local detector verification does not establish successful backend API integration.
- Production Android fingerprinting and automatic SMS notification monitoring are not claimed as end-to-end verified.

## 7. Final Status

| Verification | Result |
|---|---|
| Full regression suite | 232 passed |
| Six-field response structure | PASS |
| Runtime response data types | PASS |
| Approved risk-level source values | Verified |
| Sender mismatch logic inspection | Completed |
| End-to-end API integration | Pending |

**Overall:** Local URL detector and response-structure verification completed. Further backend and cross-channel integration verification remains separate.

**Branch:** `ai-de`

**Code modifications for this verification:** None.


### Lookalike Detection Regression Tests

Two lookalike detection test suites were executed independently.

1. `python -m pytest tests/test_lookalike_nov15.py -v`
   - Result: 13 passed.

2. `python -m pytest tests/test_lookalike_hardening_nov16.py -v`
   - Result: 14 passed.

Total: 27 tests passed across both suites.

No failures were reported in either test run.

### Hostname Privacy Hardening Tests

Executed the hostname privacy hardening regression test suite.

**Command:**
```powershell
python -m pytest tests/test_hostname_hardening_nov16.py -v
```

**Result:** 36 passed.

No test failures were reported.

**Status:** Hostname privacy hardening test suite passed.

### Cross-Channel Integration Regression Tests

Both cross-channel regression test files were executed together.

**Command:**
```powershell
python -m pytest tests/test_cross_channel_nov15.py tests/test_cross_channel_nov17.py -v
```

**Result:** 26 passed.

No test failures were reported.

**Status:** Cross-channel integration regression tests passed.

### QR-to-URL and Manual XAI Regression Tests

Both QR/manual XAI regression test files were executed together.

**Command:**
```powershell
python -m pytest tests/test_qr_manual_xai_nov16.py tests/test_qr_url_day3.py -v
```

**Result:** 43 passed.

No test failures were reported.

**Status:** QR-to-URL and manual XAI regression test suites passed.

### URL Detection, Parsing, Regression and XAI Tests

Five URL-focused test files were executed together.

**Command:**
```powershell
python -m pytest tests/test_link_analysis_day2.py tests/test_url_detector.py tests/test_url_parsing_day2.py tests/test_url_regression_day3.py tests/test_url_xai_day2.py -v
```

**Result:** 100 passed.

All five test files completed successfully with no reported test failures.

**Status:** URL detection, URL parsing, regression and explainability test suites passed.


### Day 4 URL Audit Evidence — JSON Validation

The existing 20-case URL audit JSON was independently validated using PowerShell.

**Validation command:**
```powershell
$audit = Get-Content .\docs\debashree\day4_url_audit.json -Raw | ConvertFrom-Json
```

**Results:**
- Total records: 20
- All contract checks passed: True
- Record IDs: D01 through D20
- JSON parsing: Successful

**Status:** All 20 audit records passed the recorded contract validation check.
