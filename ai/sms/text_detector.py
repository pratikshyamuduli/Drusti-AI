
"""
Drusti AI — SMS and Email Text Detector
Developer: Shakti
Date: November 12, 2026

Uses:
1. Existing TF-IDF + Logistic Regression model
2. Explainable, India-relevant scam warning patterns

Returns the fields required by Srusti's API contract.
"""

from functools import lru_cache
from pathlib import Path
import re

import joblib


ROOT = Path(__file__).resolve().parents[2]
MODEL_PATH = ROOT / "ai" / "sms" / "sms_model.joblib"

LIMITATIONS = (
    "Automated warning only; not proof of fraud or safety. "
    "The ML baseline was trained on English spam data, "
    "not validated Indian fraud or Odia data."
)

SAFE_ACTIONS = [
    "Do not share OTPs, PINs, or passwords.",
    "Verify the claim through an independently found official channel.",
    "Do not open or pay through suspicious links.",
]

# These patterns are initial rules, not a validated fraud dataset.
# Each rule has a machine-readable signal, scam category,
# explanation, and severity.
SCAM_RULES = [
    {
        "signal": "otp_request",
        "pattern": r"\b(?:share|send|tell|provide|give|reply)\b.{0,70}\b(?:otp|one.time.password|pin)\b",
        "scam_type": "credential_theft",
        "reason": "The message asks the recipient to disclose an OTP or PIN.",
        "severity": "high",
    },
    {
        "signal": "kyc_account_threat",
        "pattern": r"\bkyc\b.{0,100}\b(?:block|blocked|suspend|suspended|freeze|frozen|deactivat\w*)\b|\b(?:block|suspend|freeze)\w*\b.{0,100}\bkyc\b",
        "scam_type": "bank_impersonation",
        "reason": "The message links KYC verification to a threat of account restriction.",
        "severity": "high",
    },
    {
        "signal": "digital_arrest_claim",
        "pattern": r"\b(?:digital arrest|virtual arrest|online arrest)\b",
        "scam_type": "authority_impersonation",
        "reason": "The message makes a suspicious digital-arrest claim.",
        "severity": "high",
    },

{
    "signal": "electricity_disconnection_threat",
    "pattern": (
        r"\b(?:electricity|power|bijli)\b"
        r".{0,120}"
        r"\b(?:disconnect(?:ed|ion)?|cut off|payment now|pay immediately)\b"
    ),
    "scam_type": "utility_impersonation",
    "reason": "The message threatens electricity disconnection or immediate payment.",
    "severity": "high",
},
    {
        "signal": "job_advance_fee",
        "pattern": r"\b(?:job|recruitment|employment)\b.{0,120}\b(?:registration fee|processing fee|advance payment|pay to join)\b",
        "scam_type": "job_scam",
        "reason": "The message links a job opportunity to an upfront fee.",
        "severity": "high",
    },
    {
        "signal": "courier_payment_demand",
        "pattern": r"\b(?:courier|parcel|package)\b.{0,120}\b(?:pay|payment|fee|fine)\b",
        "scam_type": "courier_impersonation",
        "reason": "The message links a parcel or courier claim to a payment demand.",
        "severity": "medium",
    },
    {
        "signal": "prize_fee_demand",
        "pattern": r"\b(?:prize|lottery|reward)\b.{0,120}\b(?:pay|fee|charge|deposit)\b",
        "scam_type": "prize_scam",
        "reason": "The message links a prize or reward to an upfront payment.",
        "severity": "medium",
    },
    {
        "signal": "urgency_pressure",
        "pattern": r"\b(?:act now|immediately|within 10 minutes|final warning|last chance)\b",
        "scam_type": "unknown",
        "reason": "The message uses pressure or urgent language.",
        "severity": "medium",
    },
]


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


def _contains_odia(text):
    """Detect Odia Unicode characters."""
    return bool(re.search(r"[\u0B00-\u0B7F]", text))


def _matched_rules(message):
    """Find matching scam-warning rules."""
    matches = []

    for rule in SCAM_RULES:
        if re.search(
            rule["pattern"],
            message,
            flags=re.IGNORECASE,
        ):
            matches.append(rule)

    return matches


def _spam_probability(model, message):
    """Return estimated spam probability or None."""
    if model is None:
        return None

    try:
        classes = list(model.classes_)
        spam_index = classes.index(1)
        probabilities = model.predict_proba([message])[0]
        return float(probabilities[spam_index])
    except Exception:
        return None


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
        "signals": signals if signals is not None else [],
        "reasons": reasons if reasons is not None else [],
        "safe_actions": (
            safe_actions
            if safe_actions is not None
            else list(SAFE_ACTIONS)
        ),
        "limitations": limitations,
    }


def analyze_text(text, source, subject=""):
    """
    Analyze pasted SMS or email content.

    Args:
        text: Message body.
        source: "sms" or "email".
        subject: Optional email subject.

    Returns:
        Dictionary compatible with backend AnalysisResponse.
    """

    # Validate function inputs.
    if source not in ("sms", "email"):
        raise ValueError("source must be 'sms' or 'email'")

    if not isinstance(text, str):
        raise ValueError("text must be a string")

    if not isinstance(subject, str):
        raise ValueError("subject must be a string")

    if len(text) > 5000:
        raise ValueError("text exceeds 5000 characters")

    if len(subject) > 300:
        raise ValueError("subject exceeds 300 characters")

    if not text.strip():
        return _result(
            "unable_to_assess",
            reasons=["The message body is empty."],
        )

    # Email subjects can contain warning signs too.
    message = (
        f"{subject.strip()} {text.strip()}".strip()
        if source == "email"
        else text.strip()
    )

    matches = _matched_rules(message)

    signals = [item["signal"] for item in matches]
    reasons = [item["reason"] for item in matches]

    high_matches = [
        item for item in matches
        if item["severity"] == "high"
    ]

    medium_matches = [
        item for item in matches
        if item["severity"] == "medium"
    ]

    # Choose the strongest specific rule category.
    specific_matches = [
        item for item in matches
        if item["scam_type"] != "unknown"
    ]

    if high_matches:
        scam_type = high_matches[0]["scam_type"]
    elif specific_matches:
        scam_type = specific_matches[0]["scam_type"]
    else:
        scam_type = "unknown"

    # English SMS spam model is not validated for Odia.
    contains_odia = _contains_odia(message)

    if contains_odia:
        probability = None
        model_note = (
            "Odia text detected. The English ML model "
            "was not applied."
        )
    else:
        model = _load_model()
        probability = _spam_probability(model, message)
        model_note = (
            "English ML model unavailable or unable to predict."
            if probability is None
            else "English spam model applied."
        )

    # Strong explicit warning patterns receive high concern.
    if high_matches:
        risk = "high"

    # Weaker indicators indicate medium concern.
    elif medium_matches:
        risk = "medium"

    # A strong English spam score is only a warning.
    elif probability is not None and probability >= 0.80:
        risk = "medium"
        signals.append("ml_spam_pattern")
        reasons.append(
            "The English spam classifier found patterns "
            "similar to spam in its training data."
        )

    # Low concern is allowed only with a working model,
    # no matched rules, and a low spam probability.
    elif probability is not None and probability <= 0.35:
        risk = "low"
        reasons.append(
            "No configured scam rules matched, and the "
            "English spam model found limited spam-like "
            "patterns."
        )

    else:
        risk = "unable_to_assess"
        reasons.append(
            "Available evidence is insufficient for a "
            "reliable warning level."
        )

    return _result(
        risk_level=risk,
        scam_type=scam_type,
        signals=signals,
        reasons=reasons,
        limitations=f"{LIMITATIONS} {model_note}",
    )
