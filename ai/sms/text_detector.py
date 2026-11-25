
"""
Drusti AI — SMS and Email Text Detector
Developer: Shakti
Updated: November 13, 2026

Uses:
1. Existing TF-IDF + Logistic Regression model
2. Explainable, India-relevant scam warning patterns
3. Context-aware handling of selected false positives

Returns the six fields required by Srusti's API contract.

This is an MVP warning system, not proof of fraud.
"""

from functools import lru_cache
from pathlib import Path
import re

import joblib


ROOT = Path(__file__).resolve().parents[2]
MODEL_PATH = ROOT / "ai" / "sms" / "sms_model.joblib"

LIMITATIONS = (
    "This is an automated warning only and is not proof of fraud or safety. "
    "The ML baseline was trained on English spam data and has not been "
    "validated on Indian fraud or Odia data."
)

SAFE_ACTIONS = [
    "Do not share OTPs, PINs, or passwords.",
    "Verify the claim through an independently found official channel.",
    "Do not open or pay through suspicious links.",
]


# --------------------------------------------------
# Scam warning rules
# --------------------------------------------------

SCAM_RULES = [
    {
        "signal": "otp_request",
        "pattern": (
            r"\b(?:share|send|tell|provide|give|reply"
            r"|submit|enter)\b"
            r".{0,70}?"
            r"\b(?:otp|one.time.password|pin)\b"
        ),
        "scam_type": "credential_theft",
        "reason": (
            "The message asks the recipient to disclose "
            "an OTP or PIN."
        ),
        "severity": "high",
    },
    {
        "signal": "kyc_account_threat",
        "pattern": (
            r"\bkyc\b.{0,100}"
            r"\b(?:block|blocked|suspend|suspended|"
            r"freeze|frozen|deactivat\w*)\b"
            r"|"
            r"\b(?:block|suspend|freeze)\w*\b"
            r".{0,100}\bkyc\b"
        ),
        "scam_type": "bank_impersonation",
        "reason": (
            "The message links KYC verification to "
            "a threat of account restriction."
        ),
        "severity": "high",
    },
    {
        "signal": "digital_arrest_claim",
        "pattern": (
            r"\b(?:digital arrest|virtual arrest|"
            r"online arrest)\b"
        ),
        "scam_type": "authority_impersonation",
        "reason": (
            "The message makes a suspicious "
            "digital-arrest claim."
        ),
        "severity": "high",
    },
    {
        "signal": "electricity_disconnection_threat",
        "pattern": (
            r"\b(?:electricity|power|bijli)\b"
            r".{0,120}"
            r"\b(?:disconnect(?:ed|ion)?|cut off|"
            r"payment now|pay immediately)\b"
        ),
        "scam_type": "utility_impersonation",
        "reason": (
            "The message threatens electricity "
            "disconnection or immediate payment."
        ),
        "severity": "high",
    },
    {
        "signal": "job_advance_fee",
        "pattern": (
            r"\b(?:job|recruitment|employment)\b"
            r".{0,120}"
            r"\b(?:registration fee|processing fee|"
            r"advance payment|pay to join)\b"
        ),
        "scam_type": "job_scam",
        "reason": (
            "The message links a job opportunity "
            "to an upfront fee."
        ),
        "severity": "high",
    },
    {
        "signal": "courier_payment_demand",
        "pattern": (
            r"\b(?:courier|parcel|package)\b"
            r".{0,120}"
            r"\b(?:pay|payment|fee|fine)\b"
        ),
        "scam_type": "courier_impersonation",
        "reason": (
            "The message links a parcel or courier "
            "claim to a payment demand."
        ),
        "severity": "medium",
    },
    {
        "signal": "prize_fee_demand",
        "pattern": (
            r"\b(?:prize|lottery|reward)\b"
            r".{0,120}"
            r"\b(?:pay|fee|charge|deposit)\b"
        ),
        "scam_type": "prize_scam",
        "reason": (
            "The message links a prize or reward "
            "to an upfront payment."
        ),
        "severity": "medium",
    },
    {
        "signal": "urgency_pressure",
        "pattern": (
            r"\b(?:act now|immediately|within 10 minutes|"
            r"final warning|last chance)\b"
        ),
        "scam_type": "unknown",
        "reason": (
            "The message uses pressure or urgent language."
        ),
        "severity": "medium",
    },
]


# --------------------------------------------------
# Load the existing trusted ML model
# --------------------------------------------------

@lru_cache(maxsize=1)
def _load_model():
    """
    Load the local trusted model once.

    If it is missing or unreadable, return None.
    Never download models automatically.
    """
    if not MODEL_PATH.is_file():
        return None

    try:
        return joblib.load(MODEL_PATH)
    except Exception:
        return None


# --------------------------------------------------
# Language detection
# --------------------------------------------------

def _contains_odia(text):
    """Detect Odia Unicode characters."""
    return bool(re.search(r"[\u0B00-\u0B7F]", text))


# --------------------------------------------------
# False-positive handling
# --------------------------------------------------

def _is_otp_safety_advice(message, match):
    """
    Identify an OTP disclosure phrase preceded by
    a nearby explicit prohibition.

    The check is applied separately to every regex
    match, allowing a later genuine request to remain.

    This is a narrow English-language heuristic.
    """

    prefix = message[
        max(0, match.start() - 35):
        match.start()
    ]

    return bool(
        re.search(
            r"\b(?:never|do\s+not|don't)\s*$",
            prefix,
            flags=re.IGNORECASE,
        )
    )


def _is_scheduled_maintenance_notice(message):
    """
    Identify a possible legitimate scheduled
    electricity maintenance notice.

    Do not suppress the warning if an immediate
    payment demand is also detected.

    This exception is limited to the configured
    English maintenance and payment phrases.
    """

    maintenance = re.search(
        r"\b(?:scheduled|planned)\s+maintenance\b",
        message,
        flags=re.IGNORECASE,
    )

    payment_demand = re.search(
        (
            r"\b(?:pay\s+(?:now|immediately)|"
            r"payment\s+(?:now|immediately)|"
            r"urgent\s+payment|"
            r"pay\s+to\s+avoid|"
            r"pay\s+before)\b"
        ),
        message,
        flags=re.IGNORECASE,
    )

    return bool(maintenance and not payment_demand)


# --------------------------------------------------
# Explainable rule matching
# --------------------------------------------------

def _matched_rules(message):
    """
    Find applicable scam-warning rules.

    Each rule can have multiple regex matches.
    The OTP rule evaluates every occurrence
    separately rather than rejecting the entire
    message after finding one safety instruction.
    """

    matches = []

    for rule in SCAM_RULES:
        found = list(
            re.finditer(
                rule["pattern"],
                message,
                flags=re.IGNORECASE,
            )
        )

        if not found:
            continue

        signal = rule["signal"]

        # Ignore only OTP matches covered by
        # an explicit nearby safety prohibition.
        if signal == "otp_request":
            valid_matches = [
                match
                for match in found
                if not _is_otp_safety_advice(
                    message,
                    match,
                )
            ]

            if not valid_matches:
                continue

        # Scheduled maintenance alone is not
        # sufficient evidence of a scam threat.
        if signal == "electricity_disconnection_threat":
            if _is_scheduled_maintenance_notice(message):
                continue

        matches.append(rule)

    return matches


# --------------------------------------------------
# ML spam probability
# --------------------------------------------------

def _spam_probability(model, message):
    """Return estimated spam probability or None."""

    if model is None:
        return None

    try:
        classes = list(model.classes_)
        spam_index = classes.index(1)

        probabilities = model.predict_proba(
            [message]
        )[0]

        return float(probabilities[spam_index])

    except Exception:
        return None


# --------------------------------------------------
# Standard API response
# --------------------------------------------------

def _result(
    risk_level,
    scam_type="unknown",
    signals=None,
    reasons=None,
    safe_actions=None,
    limitations=LIMITATIONS,
):
    """Build the exact API-compatible response."""

    return {
        "risk_level": risk_level,
        "scam_type": scam_type,
        "signals": (
            signals if signals is not None else []
        ),
        "reasons": (
            reasons if reasons is not None else []
        ),
        "safe_actions": (
            safe_actions
            if safe_actions is not None
            else list(SAFE_ACTIONS)
        ),
        "limitations": limitations,
    }


# --------------------------------------------------
# Main SMS and email analysis function
# --------------------------------------------------

def analyze_text(text, source, subject=""):
    """
    Analyze SMS or email content.

    Args:
        text: Message body.
        source: "sms" or "email".
        subject: Optional email subject.

    Returns:
        Dictionary compatible with backend
        AnalysisResponse.
    """

    # Validate input source.
    if source not in ("sms", "email"):
        raise ValueError(
            "source must be 'sms' or 'email'"
        )

    # Validate input types.
    if not isinstance(text, str):
        raise ValueError(
            "text must be a string"
        )

    if not isinstance(subject, str):
        raise ValueError(
            "subject must be a string"
        )

    # Enforce input length limits.
    if len(text) > 5000:
        raise ValueError(
            "text exceeds 5000 characters"
        )

    if len(subject) > 300:
        raise ValueError(
            "subject exceeds 300 characters"
        )

    # Empty input cannot be reliably assessed.
    if not text.strip():
        return _result(
            "unable_to_assess",
            reasons=[
                "The message body is empty."
            ],
        )

    # Email subjects can contain warning signs.
    # SMS ignores the subject argument.
    message = (
        f"{subject.strip()} {text.strip()}".strip()
        if source == "email"
        else text.strip()
    )

    # Find explainable warning signals.
    matches = _matched_rules(message)

    signals = [
        item["signal"]
        for item in matches
    ]

    reasons = [
        item["reason"]
        for item in matches
    ]

    high_matches = [
        item
        for item in matches
        if item["severity"] == "high"
    ]

    medium_matches = [
        item
        for item in matches
        if item["severity"] == "medium"
    ]

    # Prefer a specific scam category.
    specific_matches = [
        item
        for item in matches
        if item["scam_type"] != "unknown"
    ]

    if high_matches:
        scam_type = high_matches[0]["scam_type"]

    elif specific_matches:
        scam_type = specific_matches[0]["scam_type"]

    else:
        scam_type = "unknown"

    # The English ML model has not been
    # validated for Odia-language messages.
    contains_odia = _contains_odia(message)

    if contains_odia:
        probability = None

        model_note = (
            "Odia text detected. The English ML model "
            "was not applied."
        )

    else:
        model = _load_model()

        probability = _spam_probability(
            model,
            message,
        )

        model_note = (
            "English ML model unavailable or "
            "unable to predict."
            if probability is None
            else "English spam model applied."
        )

    # Strong warning rules take priority.
    if high_matches:
        risk = "high"

    # Weaker warning rules indicate
    # medium concern.
    elif medium_matches:
        risk = "medium"

    # High English spam score is a warning,
    # not proof of fraud.
    elif (
        probability is not None
        and probability >= 0.80
    ):
        risk = "medium"

        signals.append(
            "ml_spam_pattern"
        )

        reasons.append(
            "The English spam classifier found "
            "patterns similar to spam in its "
            "training data."
        )

    # Low concern requires a working model
    # and limited spam-like evidence.
    elif (
        probability is not None
        and probability <= 0.35
    ):
        risk = "low"

        reasons.append(
            "No configured scam rules matched, "
            "and the English spam model found "
            "limited spam-like patterns."
        )

    else:
        risk = "unable_to_assess"

        reasons.append(
            "Available evidence is insufficient "
            "for a reliable warning level."
        )

    return _result(
        risk_level=risk,
        scam_type=scam_type,
        signals=signals,
        reasons=reasons,
        limitations=(
            f"{LIMITATIONS} {model_note}"
        ),
    )
