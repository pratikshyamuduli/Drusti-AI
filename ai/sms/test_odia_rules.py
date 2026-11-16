
"""November 15 Odia-rule prototype unit tests."""

import pytest

from ai.sms.odia_rules import analyze_odia


REQUIRED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


@pytest.mark.parametrize(
    "text,expected_signal",
    [
        (
            "ଆପଣଙ୍କ OTP ତୁରନ୍ତ ପଠାନ୍ତୁ ।",
            "odia_otp_disclosure_request",
        ),
        (
            "ଆପଣଙ୍କ ଖାତା ବନ୍ଦ ହେବ । KYC ତୁରନ୍ତ କରନ୍ତୁ ।",
            "odia_account_threat",
        ),
        (
            "ବିଦ୍ୟୁତ ସଂଯୋଗ କଟିଯିବ । ତୁରନ୍ତ ଟଙ୍କା ଦିଅନ୍ତୁ ।",
            "odia_threat_payment",
        ),
        (
            "ଚାକିରି ପାଇବା ପାଇଁ ପ୍ରଥମେ ପଞ୍ଜୀକରଣ ଫି ଦିଅନ୍ତୁ ।",
            "odia_job_advance_fee",
        ),
        (
            "ଆପଣ ପୁରସ୍କାର ଜିତିଛନ୍ତି । ପ୍ରଥମେ ଫି ଦିଅନ୍ତୁ ।",
            "odia_prize_fee",
        ),
        (
            "ଆପଣଙ୍କ ପାର୍ସଲ ପାଇଁ ତୁରନ୍ତ ଶୁଳ୍କ ଦିଅନ୍ତୁ ।",
            "odia_courier_fee",
        ),
    ],
)
def test_explicit_suspicious_patterns(text, expected_signal):
    result = analyze_odia(text)
    assert result["risk_level"] == "high"
    assert expected_signal in result["signals"]


@pytest.mark.parametrize(
    "text",
    [
        "ଦୟାକରି ଆପଣଙ୍କ OTP କାହାକୁ ଦିଅନ୍ତୁ ନାହିଁ ।",
        "ଆସନ୍ତାକାଲି ନିର୍ଦ୍ଧାରିତ ବିଦ୍ୟୁତ ରକ୍ଷଣାବେକ୍ଷଣ ହେବ ।",
        "ଆଜି ଆମ ଶ୍ରେଣୀ ସକାଳ ଦଶଟାରେ ଆରମ୍ଭ ହେବ ।",
        "ଆପଣଙ୍କ ପାର୍ସଲ ଆସନ୍ତାକାଲି ପହଞ୍ଚିବ ।",
    ],
)
def test_harmless_examples_are_not_high(text):
    result = analyze_odia(text)
    assert result["risk_level"] != "high"
    assert result["signals"] == []


def test_empty_text_is_unassessable():
    result = analyze_odia("")
    assert result["risk_level"] == "unable_to_assess"


def test_non_odia_is_unassessable():
    result = analyze_odia("Please attend the meeting")
    assert result["risk_level"] == "unable_to_assess"


def test_six_field_contract():
    result = analyze_odia("ଆପଣଙ୍କ OTP ତୁରନ୍ତ ପଠାନ୍ତୁ ।")
    assert set(result) == REQUIRED_FIELDS
    assert isinstance(result["signals"], list)
    assert isinstance(result["reasons"], list)
    assert isinstance(result["safe_actions"], list)
    assert isinstance(result["limitations"], str)


def test_email_source_supported():
    result = analyze_odia(
        "ଆପଣଙ୍କ OTP ତୁରନ୍ତ ପଠାନ୍ତୁ ।",
        source="email",
    )
    assert "odia_otp_disclosure_request" in result["signals"]


def test_bad_source_rejected():
    with pytest.raises(ValueError):
        analyze_odia("ଏକ ସୂଚନା", source="qr")


def test_oversized_text_rejected():
    with pytest.raises(ValueError):
        analyze_odia("ଅ" * 5001)
