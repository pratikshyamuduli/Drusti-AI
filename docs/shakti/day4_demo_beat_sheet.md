# Drusti AI â€” Three-Minute Demo Beat Sheet

**Date:** November 14, 2026
**Prepared by:** Shakti
**Project:** Drusti AI
**Tagline:** Your digital eyes against fraud.

## Demo Goal

Show how Drusti AI helps users recognize suspicious digital messages through explainable warnings, safe-action guidance, and accessible English/Odia interface text.

**Total target duration:** 3 minutes

## 0:00â€“0:20 â€” Problem Introduction

**Visual:** Drusti AI logo, application opening screen, and problem statement.

**Narration:**

"Digital scams often arrive through ordinary-looking messages, suspicious links, and QR codes. People may face fake KYC warnings, OTP requests, and impersonation attempts. Drusti AI is designed to help users recognize these warning signs before taking action."

## 0:20â€“0:45 â€” Solution Overview

**Visual:** Main application screen and available analysis options.

**Narration:**

"Drusti AI is an explainable scam-risk warning system. It analyzes submitted content and provides a risk level, reasons for concern, and recommended safety actions. Its goal is to support safer decisions, not to declare that every suspicious message is definitely fraudulent."

## 0:45â€“1:20 â€” SMS Scam Detection

**Visual:** SMS analysis screen.

**Synthetic input:**

Please share your OTP immediately.

**Narration:**

"Here is a suspicious SMS requesting an OTP. Our detector recognizes the OTP disclosure request as a high-severity warning signal. Instead of showing only a label, it explains the concern and advises the user not to share sensitive credentials."

**Show:** Risk level, explanation, and safe actions.

## 1:20â€“1:45 â€” Email Analysis

**Visual:** Email analysis screen.

**Subject:** You are under digital arrest

**Body:** Contact our office immediately.

**Narration:**

"Drusti AI also analyzes manually submitted email content. In this example, the subject contains a suspicious digital-arrest claim. The detector can identify that warning sign and explain why independent verification is important."

**Show:** Email subject, message, and warning result.

## 1:45â€“2:10 â€” QR and URL Awareness

**Visual:** QR scanner or decoded QR payload review, using whichever functionality the frontend team has successfully verified.

**Narration:**

"QR codes can contain web links, ordinary text, or payment-related information. Drusti AI's QR and URL workflow helps users inspect decoded content and recognize potential warning signs. Scanning a code alone does not prove that it is safe."

**Show:** A verified synthetic QR demonstration.

**Important:** Do not claim end-to-end QR risk detection unless the frontend and URL-module integration has been confirmed.

## 2:10â€“2:35 â€” English/Odia Warnings

**Visual:** English/Odia warning text in the application, if the frontend has been verified.

**Narration:**

"Accessible warnings are important. Our English and Odia warning messages have been manually reviewed for clarity and consistent meaning. The application uses careful wording because automated detection is not proof of fraud."

**Show:** English/Odia warning messages.

**Important:** Translation support must not be described as validated Odia-language ML scam detection.

## 2:35â€“3:00 â€” Impact and Closing

**Visual:** Drusti AI summary screen, safety recommendations, logo, and tagline.

**Narration:**

"Drusti AI brings together explainable message analysis, URL awareness, and understandable safety guidance. By helping people recognize warning signs and verify suspicious claims, we aim to make digital interactions safer and more accessible."

**Closing text:**

Drusti AI
Your digital eyes against fraud.

## Technical Evidence for Team Preparation

- English SMS spam baseline accuracy: 97.97% on a held-out test set.
- SMS module regression tests: 44 passed.
- English/Odia warning strings manually reviewed by Shakti and teammates.
- Six-field SMS analysis response contract maintained.
- Live authenticated backend verification requires final confirmation.

The baseline accuracy must not be presented as the accuracy of the complete fraud-detection system.

## Final Video Checklist

- [ ] Use synthetic examples only.
- [ ] Verify the screens before recording.
- [ ] Show explanations and safe actions.
- [ ] Confirm QR demonstration behavior.
- [ ] Confirm English/Odia display.
- [ ] Avoid unverified deployment claims.
- [ ] Keep the final video within three minutes.
- [ ] Coordinate final recording with Pratikshya and Srusti.

**Status:** Narration and demonstration sequence prepared; final video recording pending team confirmation.