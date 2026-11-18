
"""November 16 conservative Odia-rule regression tests."""

import pytest

from ai.sms.odia_rules import analyze_odia, SIGNAL_DETAILS


FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


@pytest.mark.parametrize(
    "text",
    [
        "ଦୟାକରି OTP କାହାକୁ ଦିଅନ୍ତୁ ନାହିଁ ।",
        "ଆପଣଙ୍କ OTP କାହାକୁ ପଠାନ୍ତୁ ନାହିଁ ।",
        "ବିଦ୍ୟୁତ ରକ୍ଷଣାବେକ୍ଷଣ ଆସନ୍ତାକାଲି ହେବ ।",
        "ପୁରସ୍କାର ବିଷୟରେ ସୂଚନା ମିଳିଛି ।",
        "ପାର୍ସଲ ଆସନ୍ତାକାଲି ପହଞ୍ଚିବ ।",
        "ଚାକିରି ସାକ୍ଷାତକାର ଆସନ୍ତାକାଲି ହେବ ।",
        "ବିଦ୍ୟୁତ ସଂଯୋଗ କଟିଯିବ । ଟଙ୍କା ଦିଅନ୍ତୁ ନାହିଁ ।",
    ],
)
def test_harmless_messages_do_not_trigger_high(text):
    result = analyze_odia(text)
    assert result["risk_level"] == "unable_to_assess"
    assert result["signals"] == []


def test_digital_arrest_payment_has_specific_signal():
    result = analyze_odia(
        "ଆପଣଙ୍କୁ ଡିଜିଟାଲ ଗିରଫ କରାଯାଇଛି । "
        "ତୁରନ୍ତ ଟଙ୍କା ଦିଅନ୍ତୁ ।"
    )
    assert result["risk_level"] == "high"
    assert "odia_digital_arrest_payment" in result["signals"]


def test_real_otp_request_is_still_detected():
    result = analyze_odia(
        "ଆପଣଙ୍କ OTP ଏବେ ପଠାନ୍ତୁ ।"
    )
    assert "odia_otp_disclosure_request" in result["signals"]


def test_email_uses_same_six_field_contract():
    result = analyze_odia(
        "ଆପଣଙ୍କ ଖାତା ବନ୍ଦ ହେବ । KYC ତୁରନ୍ତ କରନ୍ତୁ ।",
        source="email",
    )
    assert set(result) == FIELDS
    assert result["risk_level"] == "high"


@pytest.mark.parametrize(
    "text",
    [
        "ଦୟାକରି ଖାତା ବିଷୟରେ ଯୋଗାଯୋଗ କରନ୍ତୁ ।",
        "ଏକ ଜରୁରୀ ସୂଚନା ଅଛି ।",
        "ଦୟାକରି KYC ସ୍ଥିତି ଦେଖନ୍ତୁ ।",
    ],
)
def test_ambiguous_messages_remain_uncertain(text):
    result = analyze_odia(text)
    assert result["risk_level"] == "unable_to_assess"
    assert result["signals"] == []


def test_every_signal_has_a_reason_and_action():
    result = analyze_odia(
        "ଆପଣଙ୍କୁ ଡିଜିଟାଲ ଗିରଫ କରାଯାଇଛି । "
        "ତୁରନ୍ତ ଟଙ୍କା ଦିଅନ୍ତୁ ।"
    )

    assert len(result["signals"]) == len(result["reasons"])

    for signal, reason in zip(
        result["signals"], result["reasons"]
    ):
        mapped_reason, _, mapped_action = SIGNAL_DETAILS[signal]
        assert reason == mapped_reason
        assert mapped_action in result["safe_actions"]


def test_no_signal_is_not_a_safety_certificate():
    result = analyze_odia("ଆଜି ଏକ ସଭା ଅଛି ।")
    assert result["risk_level"] == "unable_to_assess"
    assert "not proof of safety" in result["limitations"]


def test_empty_message():
    assert analyze_odia("")["risk_level"] == "unable_to_assess"


def test_invalid_source_rejected():
    with pytest.raises(ValueError):
        analyze_odia("ଏକ ସୂଚନା", source="qr")


def test_oversized_input_rejected():
    with pytest.raises(ValueError):
        analyze_odia("ଅ" * 5001)
