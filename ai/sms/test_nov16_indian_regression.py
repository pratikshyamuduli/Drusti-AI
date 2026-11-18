
"""November 16 Indian SMS/email regression tests."""

import pytest

from ai.sms.text_detector import analyze_text


FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


@pytest.mark.parametrize(
    "text,forbidden_signal",
    [
        (
            "Never share your OTP or PIN with anyone.",
            "otp_request",
        ),
        (
            "Do not provide your OTP to unknown callers.",
            "otp_request",
        ),
        (
            "Scheduled electricity maintenance tomorrow.",
            "electricity_disconnection_threat",
        ),
        (
            "Power interruption is planned for routine maintenance.",
            "electricity_disconnection_threat",
        ),
    ],
)
def test_ordinary_message_has_no_target_false_warning(
    text, forbidden_signal
):
    result = analyze_text(text, "sms")
    assert forbidden_signal not in result["signals"]


@pytest.mark.parametrize(
    "text,required_signal",
    [
        (
            "Share your OTP immediately to stop account suspension.",
            "otp_request",
        ),
        (
            "Electricity will be disconnected. Pay immediately.",
            "electricity_disconnection_threat",
        ),
        (
            "Your bank account will be blocked unless "
            "you complete KYC immediately.",
            "kyc_account_threat",
        ),
    ],
)
def test_known_high_signal_scam_patterns(
    text, required_signal
):
    result = analyze_text(text, "sms")
    assert result["risk_level"] == "high"
    assert required_signal in result["signals"]


def test_ordinary_email_pathway():
    result = analyze_text(
        "Your class meeting is scheduled tomorrow.",
        "email",
        subject="Class update",
    )
    assert set(result) == FIELDS
    assert "otp_request" not in result["signals"]


def test_suspicious_kyc_email():
    result = analyze_text(
        "Your bank account will be blocked unless "
        "you complete KYC immediately.",
        "email",
        subject="Urgent verification",
    )
    assert set(result) == FIELDS
    assert "kyc_account_threat" in result["signals"]


def test_explanations_exist_for_detected_signals():
    result = analyze_text(
        "Share your OTP immediately to stop account suspension.",
        "sms",
    )

    assert set(result) == FIELDS
    assert result["reasons"]
    assert result["safe_actions"]
    assert result["limitations"]


def test_unrelated_ordinary_sms_is_not_forced_high():
    result = analyze_text(
        "Your college meeting is scheduled tomorrow.",
        "sms",
    )

    assert set(result) == FIELDS
    assert "otp_request" not in result["signals"]
    assert "electricity_disconnection_threat" not in result["signals"]
