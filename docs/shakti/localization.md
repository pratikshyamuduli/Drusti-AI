# Drusti AI â€” English and Odia Localization Documentation

**Project:** Drusti AI
**Developer:** Shakti Saranjana Pradhan
**Role:** SMS/Email AI/ML Development and Localization
**GitHub Branch:** `ai-sh`
**Localization Resource:** `ai/sms/warning_strings.json`
**Documentation Period:** November 11â€“18, 2026

---

## 1. Purpose

This document describes the English and Odia warning-message localization work carried out for Drusti AI.

The objective is to provide understandable safety warnings and guidance in both languages while maintaining consistent meaning and avoiding claims that a message is definitely fraudulent.

The documentation covers:

- Supported languages.
- Localization resource structure.
- Warning-message categories.
- Automated validation.
- Human translation review.
- Known limitations.
- Localization testing evidence.

**Important:** Translating warning messages into Odia does not mean that the English machine-learning model can classify Odia messages. Odia scam detection is handled separately by a limited rule-based prototype.

## 2. Supported Languages

The localization resource contains two language sections.

| Language | Language Code | Purpose |
|---|---|---|
| English | `en` | English warning messages |
| Odia | `or` | Odia warning messages |

**Resource file:**

`ai/sms/warning_strings.json`

The resource is stored in JSON format and provides corresponding warning strings for the two supported languages.

## 3. Localization Resource Structure

The JSON resource contains the following structure:

```json
{
  "en": {
    "app_name": "...",
    "risk_low": "...",
    "risk_medium": "...",
    "risk_high": "...",
    "risk_unknown": "...",
    "possible_scam": "...",
    "verify_officially": "...",
    "dont_share_otp": "...",
    "dont_click": "...",
    "report_fraud": "...",
    "limitations": "..."
  },
  "or": {
    "app_name": "...",
    "risk_low": "...",
    "risk_medium": "...",
    "risk_high": "...",
    "risk_unknown": "...",
    "possible_scam": "...",
    "verify_officially": "...",
    "dont_share_otp": "...",
    "dont_click": "...",
    "report_fraud": "...",
    "limitations": "..."
  }
}
```

The actual translation text is maintained in `ai/sms/warning_strings.json`.

### 3.1 Translation Keys

The resource contains 11 matching keys in both language sections.

| Key | English Text | Purpose |
|---|---|---|
| `app_name` | Drusti AI | Application name |
| `risk_low` | Low concern | Low-risk label |
| `risk_medium` | Medium concern | Medium-risk label |
| `risk_high` | High concern | High-risk label |
| `risk_unknown` | Unable to assess | Uncertain assessment label |
| `possible_scam` | Possible scam detected | Scam warning |
| `verify_officially` | Verify using an official source | Verification guidance |
| `dont_share_otp` | Do not share your OTP or PIN | Credential safety |
| `dont_click` | Avoid opening suspicious links | Link safety |
| `report_fraud` | Report suspected cybercrime | Reporting guidance |
| `limitations` | These are warning signs, not proof of fraud | Warning limitation |

The Odia section contains corresponding translations under the same keys.

## 4. Odia Warning Messages

The following are the actual Odia strings recorded in the localization resource.

| Key | Odia Text |
|---|---|
| `app_name` | à¬¦à­ƒà¬·à­à¬Ÿà¬¿ AI |
| `risk_low` | à¬•à¬®à­ à¬¸à¬¨à­à¬¦à­‡à¬¹ |
| `risk_medium` | à¬®à¬§à­à­Ÿà¬® à¬¸à¬¨à­à¬¦à­‡à¬¹ |
| `risk_high` | à¬…à¬§à¬¿à¬• à¬¸à¬¨à­à¬¦à­‡à¬¹ |
| `risk_unknown` | à¬¯à¬¾à¬žà­à¬š à¬•à¬°à¬¿à¬¬à¬¾ à¬¸à¬®à­à¬­à¬¬ à¬¹à­‡à¬²à¬¾ à¬¨à¬¾à¬¹à¬¿à¬ |
| `possible_scam` | à¬ à¬•à­‡à¬‡ à¬¹à­‹à¬‡à¬¥à¬¿à¬¬à¬¾à¬° à¬¸à¬®à­à¬­à¬¾à¬¬à¬¨à¬¾ à¬°à¬¹à¬¿à¬›à¬¿ |
| `verify_officially` | à¬…à¬§à¬¿à¬•à­ƒà¬¤ à¬‰à¬¤à­à¬¸à¬°à­ à¬¯à¬¾à¬žà­à¬š à¬•à¬°à¬¨à­à¬¤à­ |
| `dont_share_otp` | à¬†à¬ªà¬£à¬™à­à¬• OTP à¬•à¬¿à¬®à­à¬¬à¬¾ PIN à¬•à¬¾à¬¹à¬¾à¬•à­ à¬¦à¬¿à¬…à¬¨à­à¬¤à­ à¬¨à¬¾à¬¹à¬¿à¬ |
| `dont_click` | à¬¸à¬¨à­à¬¦à­‡à¬¹à¬œà¬¨à¬• à¬²à¬¿à¬™à­à¬•à­â€Œ à¬–à­‹à¬²à¬¨à­à¬¤à­ à¬¨à¬¾à¬¹à¬¿à¬ |
| `report_fraud` | à¬¸à¬¨à­à¬¦à­‡à¬¹à¬œà¬¨à¬• à¬¸à¬¾à¬‡à¬¬à¬° à¬…à¬ªà¬°à¬¾à¬§ à¬¬à¬¿à¬·à­Ÿà¬°à­‡ à¬…à¬­à¬¿à¬¯à­‹à¬— à¬•à¬°à¬¨à­à¬¤à­ |
| `limitations` | à¬à¬—à­à¬¡à¬¼à¬¿à¬• à¬•à­‡à¬¬à¬³ à¬¸à¬¤à¬°à­à¬•à¬¤à¬¾ à¬¸à¬™à­à¬•à­‡à¬¤, à¬ à¬•à­‡à¬‡à¬° à¬¨à¬¿à¬¶à­à¬šà¬¿à¬¤ à¬ªà­à¬°à¬®à¬¾à¬£ à¬¨à­à¬¹à­‡à¬ |

These messages provide warning labels and user-safety guidance. They do not independently perform scam classification.

## 5. Automated Localization Validation

**Test file:**

`ai/sms/test_localization.py`

The automated test loads the JSON file and performs the following checks:

1. Confirms that the English (`en`) section exists.
2. Confirms that the Odia (`or`) section exists.
3. Checks that every English key is also present in the Odia section.
4. Checks that all translation values are non-empty.

### 5.1 Test Implementation

The test uses Python's `json` module to load the localization file.

It then compares the available keys and checks that each language has non-empty values.

The test does not evaluate grammar, pronunciation, translation accuracy or whether the wording is understandable to every Odia speaker.

### 5.2 Test Command

```powershell
python -m pytest ai/sms/test_localization.py -v
```

**Recorded result:** 1 passed, 0 failures.

The November 18 release handoff also recorded a successful complete SMS-module regression run, which included the localization regression.

### 5.3 JSON Syntax Validation

The following command was also used:

```powershell
python -m json.tool ai/sms/warning_strings.json
```

**November 18 recorded result:** PASS.

This confirms that the JSON resource could be parsed successfully.

## 6. Human Translation Review

Localization work also included manual review of the warning-message wording.

### 6.1 November 11 â€” Initial Draft

The initial English and Odia warning messages were prepared in:

`ai/sms/warning_strings.json`

At this stage, Odia linguistic review was recorded as pending.

### 6.2 November 14 â€” Bilingual QA Review

The Day 4 bilingual QA report recorded a manual review by Shakti and teammates.

The review covered:

- English/Odia meaning consistency.
- Understandability of warning messages.
- Appropriate safety instructions.
- Avoidance of definitive fraud claims.
- Whether wording corrections were required.

The report recorded the reviewed warning text as approved for MVP use.

Final application display verification remained pending team confirmation.

### 6.3 November 18 â€” Final Manual Review

The November 18 handoff recorded Shakti's manual review of:

- Odia warning translations.
- Detection-rule wording.
- Meaning and clarity of safety instructions.
- Consistency with corresponding English messages.

No wording corrections were identified during this review.

This was a developer-performed manual review. Independent linguistic approval by a qualified fluent-Odia reviewer was not separately established.

## 7. Localization and Scam Detection Are Different

It is important to distinguish between translating warnings and detecting suspicious messages.

| Localization | Scam Detection |
|---|---|
| Provides English/Odia warning text | Analyses submitted message content |
| Maintained in `warning_strings.json` | Implemented through detector logic |
| Uses matching translation keys | Uses ML classification or rule-based patterns |
| Helps users understand warnings | Identifies selected suspicious indicators |
| Does not classify messages | Produces a risk assessment |

The English SMS ML baseline was trained on English SMS spam data.

The Odia detection prototype is separately implemented using conservative rule-based matching in:

`ai/sms/odia_rules.py`

The presence of Odia translations does not mean the English ML model has been trained or validated on Odia messages.

## 8. Responsible Warning Language

The warning messages are designed to communicate possible risks without presenting predictions as confirmed facts.

Important examples include:

- "Possible scam detected" rather than a definitive fraud declaration.
- "Verify using an official source" rather than relying on the message's own contact details.
- "Do not share your OTP or PIN" to reinforce credential safety.
- "These are warning signs, not proof of fraud" to communicate the limitations of automated analysis.

The same safety-oriented approach is reflected in the Odia warning resources.

## 9. Known Limitations

1. The localization resource currently contains English and Odia warning strings.
2. Automated tests check JSON structure, key presence and non-empty values, not translation quality.
3. Successful JSON validation does not establish linguistic correctness.
4. Manual developer review does not replace independent linguistic validation.
5. Final application display verification was recorded as pending in the November 14 QA report.
6. Odia translations do not establish Odia ML classification capability.
7. The Odia detector is a separate rule-based prototype with limited pattern coverage.
8. The warning messages do not guarantee that users will identify every possible scam.
9. Translation and scam-detection performance must be evaluated separately.

## 10. Supporting Files and Evidence

| File | Purpose |
|---|---|
| `ai/sms/warning_strings.json` | English and Odia warning messages |
| `ai/sms/test_localization.py` | Automated localization validation |
| `docs/shakti/synthetic_and_localization_notes.md` | Initial localization and synthetic-data notes |
| `docs/shakti/day4_bilingual_qa.md` | November 14 bilingual QA |
| `docs/shakti/nov18_final_odia_qa.md` | November 18 Odia and bilingual QA |
| `docs/shakti/nov18_sms_odia_release_handoff.md` | Final localization and release handoff evidence |

## 11. Localization Status Summary

| Activity | Recorded Status |
|---|---|
| English warning resource | Completed |
| Odia warning resource | Completed |
| Matching English/Odia keys | 11 keys in each section |
| JSON syntax validation | Passed |
| Automated localization regression | 1 passed |
| Manual review in Day 4 QA | Reported passed |
| Shakti's November 18 Odia wording review | Completed |
| Wording corrections identified in November 18 review | None |
| Independent linguistic approval | Not separately established |
| Final application display verification | Pending confirmation in Day 4 record |

## 12. Conclusion

Drusti AI's localization work provides matching English and Odia warning-message resources for the application's safety guidance.

The localization JSON passed its recorded syntax validation and automated structural test. The Day 4 QA record documented a manual bilingual review, and Shakti's November 18 handoff documented a further manual review of the Odia warning translations and detection-rule wording.

The localization work improves the accessibility of safety warnings but does not establish Odia machine-learning capability or real-world scam-detection accuracy.

**Final status:** English/Odia warning resources implemented, automated structural checks passed, and manual review documented. Independent linguistic approval and final application display verification remain separate confirmation items.