
"""Drusti AI — Conservative Odia Scam Indicators.

November 16, 2026
Owner: Shakti | Branch: ai-sh

Rule-based prototype requiring fluent-Odia review and
Srusti's approval before backend integration.

Never treat a missing warning as proof of safety.
"""

import re


LIMITATIONS = (
    "Limited rule-based assessment of selected Odia-script "
    "patterns. Tested on synthetic examples only; not "
    "validated for real-world Odia fraud detection. "
    "An unflagged message is not proof of safety."
)

GENERAL_ACTION = (
    "Verify claims through independently located official channels."
)

SIGNAL_DETAILS = {
    "odia_otp_disclosure_request": (
        "The message appears to request disclosure of an OTP or PIN.",
        "credential_theft",
        "Do not share OTPs, PINs or passwords.",
    ),
    "odia_account_threat": (
        "The message combines account restriction language "
        "with urgency.",
        "bank_impersonation",
        "Check your account using the official bank app or website.",
    ),
    "odia_threat_payment": (
        "The message combines a threatening claim "
        "with a payment demand.",
        "possible_payment_scam",
        "Do not pay solely because of a threatening message.",
    ),
    "odia_job_advance_fee": (
        "The message links a job opportunity with an upfront fee.",
        "job_scam",
        "Verify the employer independently before paying any fee.",
    ),
    "odia_prize_fee": (
        "The message links a prize claim with an upfront fee.",
        "prize_scam",
        "Do not pay a fee to claim an unverified prize.",
    ),
    "odia_courier_fee": (
        "The message links a parcel claim with a payment demand.",
        "courier_impersonation",
        "Check the shipment through the official courier website.",
    ),
    "odia_digital_arrest_payment": (
        "The message combines a digital-arrest claim "
        "with a payment demand.",
        "possible_digital_arrest_scam",
        "Do not transfer money in response to a digital-arrest threat.",
    ),
}


def _has_any(text, terms):
    return any(term in text for term in terms)


def _result(risk, signals=None):
    signals = list(signals or [])
    reasons = []
    safe_actions = []
    scam_type = "unknown"

    for signal in signals:
        reason, category, action = SIGNAL_DETAILS[signal]
        reasons.append(reason)

        if scam_type == "unknown":
            scam_type = category

        if action not in safe_actions:
            safe_actions.append(action)

    if GENERAL_ACTION not in safe_actions:
        safe_actions.append(GENERAL_ACTION)

    if not signals:
        reasons = [
            "No supported high-confidence Odia warning pattern was "
            "identified. This does not establish that the message is safe."
        ]

    return {
        "risk_level": risk,
        "scam_type": scam_type,
        "signals": signals,
        "reasons": reasons,
        "safe_actions": safe_actions,
        "limitations": LIMITATIONS,
    }


def _request_without_prohibition(message, credential=False):
    """Detect an explicit request, not a simple safety instruction."""
    parts = re.split(r"[।.!?\n]+", message)

    for part in parts:
        if not part.strip():
            continue

        if credential and not _has_any(
            part.lower(), ("otp", "pin", "ଓଟିପି")
        ):
            continue

        if not _has_any(
            part, ("ପଠାନ୍ତୁ", "ଦିଅନ୍ତୁ", "କୁହନ୍ତୁ")
        ):
            continue

        if _has_any(part, ("ନାହିଁ", "ନକରନ୍ତୁ", "ମନା")):
            continue

        return True

    return False


def analyze_odia(text, source="sms"):
    """Return the existing six-field analysis contract."""

    if source not in ("sms", "email"):
        raise ValueError("source must be sms or email")

    if not isinstance(text, str):
        raise ValueError("text must be a string")

    if len(text) > 5000:
        raise ValueError("text exceeds 5000 characters")

    message = " ".join(text.split())

    if not message:
        result = _result("unable_to_assess")
        result["reasons"] = ["The message is empty."]
        return result

    if not re.search(r"[\u0B00-\u0B7F]", message):
        result = _result("unable_to_assess")
        result["reasons"] = [
            "No Odia-script content detected by this module."
        ]
        return result

    signals = []

    def add(signal):
        if signal not in signals:
            signals.append(signal)

    lower_message = message.lower()

    threat = _has_any(
        message, ("ବନ୍ଦ ହେବ", "କଟିଯିବ", "ଗିରଫ")
    )

    urgency = _has_any(
        message, ("ତୁରନ୍ତ", "ଏବେ", "ଆଜି")
    )

    account = _has_any(
        lower_message, ("ଖାତା", "kyc")
    )

    payment_phrases = (
        "ଟଙ୍କା ଦିଅନ୍ତୁ",
        "ଫି ଦିଅନ୍ତୁ",
        "ଶୁଳ୍କ ଦିଅନ୍ତୁ",
    )

    payment_prohibitions = (
        "ଟଙ୍କା ଦିଅନ୍ତୁ ନାହିଁ",
        "ଫି ଦିଅନ୍ତୁ ନାହିଁ",
        "ଶୁଳ୍କ ଦିଅନ୍ତୁ ନାହିଁ",
    )

    payment = (
        _has_any(message, payment_phrases)
        and not _has_any(message, payment_prohibitions)
    )

    otp_request = _request_without_prohibition(
        message, credential=True
    )

    if otp_request:
        add("odia_otp_disclosure_request")

    if account and threat and urgency:
        add("odia_account_threat")

    if "ଡିଜିଟାଲ" in message and "ଗିରଫ" in message and payment:
        add("odia_digital_arrest_payment")

    if threat and payment:
        add("odia_threat_payment")

    if "ଚାକିରି" in message and payment:
        add("odia_job_advance_fee")

    if "ପୁରସ୍କାର" in message and payment:
        add("odia_prize_fee")

    if "ପାର୍ସଲ" in message and payment:
        add("odia_courier_fee")

    if signals:
        return _result("high", signals)

    return _result("unable_to_assess")
