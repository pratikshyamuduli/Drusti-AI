# Drusti AI â€” November 15 English SMS/Email Regression Review

**Date:** November 15, 2026
**Developer:** Shakti
**Branch:** `ai-sh`
**Module:** `ai/sms/text_detector.py`

## Objective

Verify that the existing English SMS/Email detector continues to recognize suspicious OTP, electricity-payment, and KYC messages without incorrectly triggering scam-rule warnings on ordinary safety advice or scheduled maintenance notices.

## Automated Test Results

| Test File | Result |
|---|---|
| `ai/sms/test_text_detector.py` | 19 passed |
| `ai/sms/test_day3_regression.py` | 17 passed |
| `ai/sms/test_localization.py` | 1 passed |
| **Total** | **37 passed** |

No failures were reported in these three test runs.

## Manual Regression Observations

| Case | Risk Level | Triggered Signals |
|---|---|---|
| OTP safety advice | unable_to_assess | None |
| OTP disclosure request | high | otp_request, urgency_pressure |
| Scheduled electricity maintenance | unable_to_assess | None |
| Electricity payment threat | high | electricity_disconnection_threat, urgency_pressure |
| Normal email | low | None |
| KYC threat email | high | kyc_account_threat, urgency_pressure |

## Findings

1. The OTP safety-advice message did not incorrectly trigger `otp_request`.
2. The actual OTP disclosure request triggered `otp_request` and `urgency_pressure`.
3. The scheduled electricity-maintenance message did not trigger `electricity_disconnection_threat`.
4. The electricity payment-threat message triggered `electricity_disconnection_threat` and `urgency_pressure`.
5. The normal email example returned `low` with no configured scam signals.
6. The suspicious KYC email returned `high` with `kyc_account_threat` and `urgency_pressure`.
7. Both email examples executed successfully through the `source="email"` pathway.
8. The detector reported that the English spam baseline was applied.

## Limitations

- These six examples are manual regression checks, not independent model evaluation.
- `unable_to_assess` does not confirm that a message is legitimate.
- The existing English spam model was trained on English spam data and has not been validated for Odia-language or Indian fraud detection.
- No real-world fraud-detection accuracy is claimed.
- The manual checks do not establish that all email subject/body combinations are correctly classified.

## Conclusion

The three selected automated regression test files passed with **37 tests and zero failures**.

All six manual scenarios produced behavior consistent with the intended English scam-rule safeguards.

No English detector changes are indicated by these results.

**Status:** Selected English SMS/Email regression checks completed successfully. Full-project regression verification and integration review remain separate tasks.