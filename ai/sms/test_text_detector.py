
"""
Day 2 tests for Drusti AI text detection.
Run from the project root using pytest.
"""

import pytest

from ai.sms import text_detector


REQUIRED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}

ALLOWED_RISKS = {
    "low",
    "medium",
    "high",
    "unable_to_assess",
}


class FakeModel:
    """
    Predictable fake model for testing.

    These tests do not depend on actual
    model accuracy or the local joblib file.
    """

    classes_ = [0, 1]

    def predict_proba(self, messages):
        message = messages[0].lower()

        if "spam marker" in message:
            return [[0.05, 0.95]]

        return [[0.95, 0.05]]


@pytest.fixture
def fake_model(monkeypatch):
    monkeypatch.setattr(
        text_detector,
        "_load_model",
        lambda: FakeModel(),
    )


def test_sms_returns_required_fields(fake_model):
    result = text_detector.analyze_text(
        "Your appointment is tomorrow.",
        "sms",
    )

    assert set(result) == REQUIRED_FIELDS


def test_risk_level_is_valid(fake_model):
    result = text_detector.analyze_text(
        "Your class starts tomorrow.",
        "sms",
    )

    assert result["risk_level"] in ALLOWED_RISKS


def test_high_risk_otp_request(fake_model):
    result = text_detector.analyze_text(
        "Please share your OTP now.",
        "sms",
    )

    assert result["risk_level"] == "high"
    assert result["scam_type"] == "credential_theft"
    assert "otp_request" in result["signals"]


def test_kyc_account_threat(fake_model):
    result = text_detector.analyze_text(
        "KYC incomplete. Your account will be blocked.",
        "sms",
    )

    assert result["risk_level"] == "high"
    assert "kyc_account_threat" in result["signals"]


def test_digital_arrest_warning(fake_model):
    result = text_detector.analyze_text(
        "You are under digital arrest.",
        "sms",
    )

    assert result["risk_level"] == "high"
    assert result["scam_type"] == "authority_impersonation"


def test_electricity_warning(fake_model):
    result = text_detector.analyze_text(
        "Electricity will be disconnected tonight.",
        "sms",
    )

    assert result["risk_level"] == "high"
    assert "electricity_disconnection_threat" in result["signals"]


def test_email_subject_is_analyzed(fake_model):
    result = text_detector.analyze_text(
        text="Contact support for more information.",
        source="email",
        subject="You are under digital arrest",
    )

    assert result["risk_level"] == "high"
    assert result["scam_type"] == "authority_impersonation"


def test_ml_spam_warning(fake_model):
    result = text_detector.analyze_text(
        "This contains a spam marker.",
        "sms",
    )

    assert result["risk_level"] == "medium"
    assert "ml_spam_pattern" in result["signals"]


def test_ordinary_message(fake_model):
    result = text_detector.analyze_text(
        "Our class begins at 10 AM tomorrow.",
        "sms",
    )

    assert result["risk_level"] == "low"
    assert result["scam_type"] == "unknown"


def test_empty_message():
    result = text_detector.analyze_text(
        "   ",
        "sms",
    )

    assert result["risk_level"] == "unable_to_assess"


def test_missing_model_returns_unknown(monkeypatch):
    monkeypatch.setattr(
        text_detector,
        "_load_model",
        lambda: None,
    )

    result = text_detector.analyze_text(
        "Your appointment is scheduled.",
        "sms",
    )

    assert result["risk_level"] == "unable_to_assess"


def test_rules_work_without_model(monkeypatch):
    monkeypatch.setattr(
        text_detector,
        "_load_model",
        lambda: None,
    )

    result = text_detector.analyze_text(
        "Share your OTP immediately.",
        "sms",
    )

    assert result["risk_level"] == "high"


def test_odia_does_not_use_english_model(monkeypatch):
    def fail_if_loaded():
        raise AssertionError(
            "English model should not be loaded for Odia"
        )

    monkeypatch.setattr(
        text_detector,
        "_load_model",
        fail_if_loaded,
    )

    result = text_detector.analyze_text(
        "ଆପଣଙ୍କ ଖାତା ଯାଞ୍ଚ କରନ୍ତୁ",
        "sms",
    )

    assert result["risk_level"] == "unable_to_assess"
    assert "Odia" in result["limitations"]


def test_invalid_source_raises_error():
    with pytest.raises(ValueError):
        text_detector.analyze_text(
            "Hello",
            "whatsapp",
        )


def test_non_string_text_raises_error():
    with pytest.raises(ValueError):
        text_detector.analyze_text(
            None,
            "sms",
        )


def test_oversized_text_raises_error():
    with pytest.raises(ValueError):
        text_detector.analyze_text(
            "A" * 5001,
            "sms",
        )


def test_oversized_subject_raises_error():
    with pytest.raises(ValueError):
        text_detector.analyze_text(
            "Hello",
            "email",
            "A" * 301,
        )


def test_safe_actions_are_present(fake_model):
    result = text_detector.analyze_text(
        "Share your OTP now.",
        "sms",
    )

    assert len(result["safe_actions"]) > 0
    assert isinstance(result["reasons"], list)
    assert isinstance(result["signals"], list)
    assert isinstance(result["limitations"], str)


def test_original_message_not_copied_into_result(fake_model):
    secret_text = "PrivateTestMessage123"

    result = text_detector.analyze_text(
        secret_text,
        "sms",
    )

    assert secret_text not in str(result)
