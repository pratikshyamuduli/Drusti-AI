# Drusti AI â€” November 16 Odia Risk Evaluation

**Date:** November 16, 2026
**Owner:** Shakti
**Branch:** `ai-sh`
**Evaluation:** Template-separated synthetic Odia messages

## Objective

Evaluate the revised conservative Odia scam-risk rules using fictional examples separate from the November 15 development messages.

## Dataset

- November 15 development cases: 24
- November 16 evaluation cases: 24
- Suspected scam: 8
- Ordinary: 8
- Ambiguous: 8
- Source: S4 â€” Team-created synthetic data
- Template-group overlap: 0
- Fluent-Odia review: Pending

## Actual Evaluation Results

| Measure | Result |
|---|---|
| True Positive (TP) | 8 |
| False Positive (FP) | 0 |
| True Negative (TN; binary no-high-alert definition) | 8 |
| False Negative (FN) | 0 |
| Unable to assess (all labels) | 16 |
| Total evaluated | 24 |

**Observed risk distribution:** 8 high-risk, 16 unable-to-assess.

## Key Findings

- H001: OTP disclosure request correctly triggered `odia_otp_disclosure_request`.
- H002: KYC/account threat triggered `odia_account_threat`.
- H003: Electricity payment threat triggered `odia_threat_payment`.
- H004â€“H006: Job, prize and courier payment scenarios triggered their respective warning signals.
- H007: Digital-arrest payment scenario triggered `odia_digital_arrest_payment` and `odia_threat_payment`.
- H008: Account/OTP scenario triggered both OTP disclosure and account-threat signals.
- H009: OTP safety advice did not trigger a high-risk warning.
- H010: Electricity maintenance notice did not trigger a high-risk warning.
- H015: Payment safety advice did not trigger a high-risk warning.
- H017â€“H024: All ambiguous examples returned `unable_to_assess`.

## Evaluation Interpretation

The binary evaluation counts an ordinary example without a high-risk alert as TN. However, the detector returned `unable_to_assess`, not a confirmed-safe classification.

All 16 uncertain outputs are separately recorded.

The eight ambiguous cases were excluded from binary TP/FP/TN/FN scoring.

## Limitations

1. The dataset is small and entirely synthetic.
2. The test cases share broad scam themes with the development examples.
3. Template-group separation does not guarantee semantic independence.
4. Fluent-Odia linguistic review is pending.
5. No real-world Odia fraud-detection accuracy is established.
6. No high-risk warning does not imply that a message is safe.
7. The prototype is not yet approved for backend integration.

## Conclusion

The revised Odia-rule prototype triggered high-risk warnings for all eight labeled suspicious synthetic examples without producing high-risk alerts on the eight ordinary examples. All eight ambiguous examples remained uncertain.

These results support continued prototype testing and technical review, not claims of production-ready or real-world detection accuracy.

**Status:** Synthetic evaluation completed; linguistic review and Srusti's integration approval pending.