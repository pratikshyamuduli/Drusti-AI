
"""
Drusti AI — Day 3 SMS/Email Regression Tests
Developer: Shakti
Date: November 13, 2026

Run:
python -m pytest ai/sms/test_day3_regression.py -v

These are synthetic functional checks.
They are not measurements of fraud-detection accuracy.
"""

import pytest

from ai.sms import text_detector


class FakeModel:
    """Predictable English model for isolated testing."""

    classes_ = [0, 1]

    def predict_proba(self, messages):
        return [[0.95, 0.05]]


@pytest.fixture
def fake_model(monkeypatch):
    """Avoid dependency on the real joblib artifact."""
    monkeypatch.setattr(
        text_detector,
        "_load_model",
        lambda: FakeModel(),
    )


def test_job_advance_fee_is_high(fake_model):
    result = text_detector.analyze_text(
        "Job opportunity: pay a registration fee to join.",
        "sms",
    )

    assert result["risk_level"] == "high"
    assert "job_advance_fee" in result["signals"]
    assert result["scam_type"] == "job_scam"


def test_courier_payment_demand_is_medium(fake_model):
    result = text_detector.analyze_text(
        "Your courier package requires a payment fee.",
        "sms",
    )

    assert result["risk_level"] == "medium"
    assert "courier_payment_demand" in result["signals"]


def test_prize_fee_demand_is_medium(fake_model):
    result = text_detector.analyze_text(
        "You won a lottery prize. Pay a fee to claim it.",
        "sms",
    )

    assert result["risk_level"] == "medium"
    assert "prize_fee_demand" in result["signals"]


def test_urgency_alone_is_medium(fake_model):
    result = text_detector.analyze_text(
        "Final warning. Act now.",
        "sms",
    )

    assert result["risk_level"] == "medium"
    assert "urgency_pressure" in result["signals"]


def test_sms_ignores_email_subject(fake_model):
    result = text_detector.analyze_text(
        text="Your appointment is tomorrow.",
        source="sms",
        subject="Digital arrest",
    )

    assert result["risk_level"] == "low"
    assert "digital_arrest_claim" not in result["signals"]


def test_email_subject_otp_request_is_high(fake_model):
    result = text_detector.analyze_text(
        text="Please review this request.",
        source="email",
        subject="Share your OTP immediately",
    )

    assert result["risk_level"] == "high"
    assert "otp_request" in result["signals"]


def test_exact_text_length_boundary(fake_model):
    result = text_detector.analyze_text(
        "A" * 5000,
        "sms",
    )

    assert result["risk_level"] == "low"
    assert set(result) == {
        "risk_level",
        "scam_type",
        "signals",
        "reasons",
        "safe_actions",
        "limitations",
    }


def test_exact_subject_length_boundary(fake_model):
    result = text_detector.analyze_text(
        text="Please review this request.",
        source="email",
        subject="A" * 300,
    )

    assert result["risk_level"] == "low"


def test_rules_work_without_model(monkeypatch):
    monkeypatch.setattr(
        text_detector,
        "_load_model",
        lambda: None,
    )

    result = text_detector.analyze_text(
        "Final warning. Act now.",
        "sms",
    )

    assert result["risk_level"] == "medium"
    assert "urgency_pressure" in result["signals"]
    assert "unavailable" in result["limitations"].lower()


def test_odia_mixed_with_english_rule(monkeypatch):
    def model_must_not_load():
        raise AssertionError(
            "English model must not load for Odia text."
        )

    monkeypatch.setattr(
        text_detector,
        "_load_model",
        model_must_not_load,
    )

    result = text_detector.analyze_text(
        "ଆପଣଙ୍କ ଖାତା Share your OTP immediately",
        "sms",
    )

    assert result["risk_level"] == "high"
    assert "otp_request" in result["signals"]
    assert "Odia text detected" in result["limitations"]
    assert "English spam model applied" not in result["limitations"]
    # ----------------------------------------
# Day 3 — False-positive regression tests
# ----------------------------------------


def test_otp_safety_advice_not_flagged(fake_model):
    result = text_detector.analyze_text(
        "Never share your OTP with anyone.",
        "sms",
    )

    assert "otp_request" not in result["signals"]
    assert result["risk_level"] != "high"


def test_do_not_share_otp_not_flagged(fake_model):
    result = text_detector.analyze_text(
        "Do not share your OTP with anyone.",
        "sms",
    )

    assert "otp_request" not in result["signals"]


def test_real_otp_request_still_flagged(fake_model):
    result = text_detector.analyze_text(
        "Please share your OTP immediately.",
        "sms",
    )

    assert result["risk_level"] == "high"
    assert "otp_request" in result["signals"]


def test_otp_safety_advice_with_actual_request(fake_model):
    result = text_detector.analyze_text(
        (
            "Never share your OTP with anyone. "
            "However, send your OTP to this number now."
        ),
        "sms",
    )

    assert result["risk_level"] == "high"
    assert "otp_request" in result["signals"]


def test_scheduled_electricity_maintenance_not_flagged(
    fake_model,
):
    result = text_detector.analyze_text(
        (
            "Electricity will be disconnected for "
            "scheduled maintenance tomorrow."
        ),
        "sms",
    )

    assert (
        "electricity_disconnection_threat"
        not in result["signals"]
    )
    assert result["risk_level"] != "high"


def test_electricity_payment_threat_still_flagged(
    fake_model,
):
    result = text_detector.analyze_text(
        (
            "Electricity will be disconnected tonight. "
            "Pay immediately to avoid disconnection."
        ),
        "sms",
    )

    assert result["risk_level"] == "high"
    assert (
        "electricity_disconnection_threat"
        in result["signals"]
    )


def test_maintenance_with_payment_threat_still_flagged(
    fake_model,
):
    result = text_detector.analyze_text(
        (
            "Scheduled electricity maintenance tomorrow. "
            "Pay immediately to avoid disconnection."
        ),
        "sms",
    )

    assert result["risk_level"] == "high"
    assert (
        "electricity_disconnection_threat"
        in result["signals"]
    )

