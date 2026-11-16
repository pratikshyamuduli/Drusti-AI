
"""
Drusti AI — Conservative Odia Scam Indicators
November 15, 2026
Developer: Shakti Saranjana Pradhan

Prototype only. Requires language review and
Srusti's integration approval.

Does not modify the English SMS model.
"""

import re


LIMITATIONS = (
    "Limited Odia-script heuristic assessment using "
    "synthetic examples. Not validated on real-world "
    "Odia fraud data. A warning is not proof of fraud; "
    "an unflagged message is not proof of safety."
)

SAFE_ACTIONS = [
    "Do not share OTPs, PINs or passwords.",
    "Verify claims using independently located official channels.",
    "Avoid paying through unverified instructions.",
]


def _result(risk, scam_type="unknown",
            signals=None, reasons=None):
    """Build the existing six-field response shape."""
    return {
        "risk_level": risk,
        "scam_type": scam_type,
        "signals": signals if signals is not None else [],
        "reasons": reasons if reasons is not None else [],
        "safe_actions": list(SAFE_ACTIONS),
        "limitations": LIMITATIONS,
    }


def _has_any(text, terms):
    """Return True when any listed phrase appears."""
    return any(term in text for term in terms)


def analyze_odia(text, source="sms"):
    """Assess selected explicit Odia-script warning patterns."""

    if source not in ("sms", "email"):
        raise ValueError("source must be sms or email")

    if not isinstance(text, str):
        raise ValueError("text must be a string")

    if len(text) > 5000:
        raise ValueError("text exceeds 5000 characters")

    message = " ".join(text.split())

    if not message:
        return _result(
            "unable_to_assess",
            reasons=["The message is empty."],
        )

    if not re.search(r"[\u0B00-\u0B7F]", message):
        return _result(
            "unable_to_assess",
            reasons=[
                "No Odia-script content detected. "
                "This module cannot assess the message."
            ],
        )

    signals = []
    reasons = []
    scam_type = "unknown"

    def add_signal(signal, reason, category):
        nonlocal scam_type
        if signal not in signals:
            signals.append(signal)
            reasons.append(reason)
        if scam_type == "unknown":
            scam_type = category

    otp = _has_any(
        message.lower(), ("otp", "pin", "ଓଟିପି")
    )

    disclosure = _has_any(
        message,
        ("ପଠାନ୍ତୁ", "ଦିଅନ୍ତୁ", "କୁହନ୍ତୁ"),
    )

    prohibition = _has_any(
        message,
        ("ନାହିଁ", "କରନ୍ତୁ ନାହିଁ"),
    )

    threat = _has_any(
        message,
        ("ବନ୍ଦ ହେବ", "କଟିଯିବ", "ଗିରଫ"),
    )

    urgency = _has_any(
        message,
        ("ତୁରନ୍ତ", "ଏବେ", "ଆଜି"),
    )

    payment = _has_any(
        message,
        ("ଟଙ୍କା ଦିଅନ୍ତୁ", "ଫି ଦିଅନ୍ତୁ",
         "ଶୁଳ୍କ ଦିଅନ୍ତୁ"),
    )

    account = _has_any(
        message,
        ("ଖାତା", "KYC", "kyc"),
    )

    if otp and disclosure and not prohibition:
        add_signal(
            "odia_otp_disclosure_request",
            "The Odia message appears to request "
            "disclosure of an OTP or PIN.",
            "credential_theft",
        )

    if account and threat and urgency:
        add_signal(
            "odia_account_threat",
            "The message combines account restriction "
            "language with urgency.",
            "bank_impersonation",
        )

    if threat and payment:
        add_signal(
            "odia_threat_payment",
            "The message combines a threatening "
            "claim with a payment demand.",
            "possible_payment_scam",
        )

    if "ଚାକିରି" in message and payment:
        add_signal(
            "odia_job_advance_fee",
            "The message links a job offer "
            "with an upfront payment.",
            "job_scam",
        )

    if "ପୁରସ୍କାର" in message and payment:
        add_signal(
            "odia_prize_fee",
            "The message links a prize claim "
            "with an upfront payment.",
            "prize_scam",
        )

    if "ପାର୍ସଲ" in message and payment:
        add_signal(
            "odia_courier_fee",
            "The message links a parcel "
            "with a payment demand.",
            "courier_impersonation",
        )

    if signals:
        return _result(
            "high",
            scam_type=scam_type,
            signals=signals,
            reasons=reasons,
        )

    return _result(
        "unable_to_assess",
        reasons=[
            "No supported high-confidence Odia scam "
            "pattern was identified. This does not "
            "mean the message is safe."
        ],
    )
