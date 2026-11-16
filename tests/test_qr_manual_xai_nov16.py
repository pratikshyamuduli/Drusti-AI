
"""
Drusti AI — Nov 16 QR/manual URL compatibility.

Tests the shared Python URL analysis function.
Does not claim to test a physical phone camera.
"""

import pytest

from ai.url.url_detector import analyze_url
from ai.url.cross_channel_reference import (
    normalized_hostname,
    same_hostname,
)


REQUIRED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


@pytest.mark.parametrize(
    "url",
    [
        "https://example.com/help",
        "https://example.com/verify",
        "https://example.com/password",
        "https://bank.example.attacker.example",
        "https://a.b.c.d.example.com/help",
        "https://example.com/%61%62%63",
        "http://192.0.2.10/verify",
        "https://bücher.example/help",
    ],
)
def test_qr_and_manual_same_detector_result(url):
    # Both paths supply the same decoded URL string.
    manual_result = analyze_url(url)
    qr_result = analyze_url(url)

    assert manual_result == qr_result


@pytest.mark.parametrize(
    "url",
    [
        "https://example.com/help",
        "https://bank.example.attacker.example",
        "ftp://example.com",
        "not-a-url",
        "",
    ],
)
def test_six_field_contract(url):
    result = analyze_url(url)

    assert set(result.keys()) == REQUIRED_FIELDS

    assert result["risk_level"] in {
        "low",
        "medium",
        "high",
        "unable_to_assess",
    }

    assert isinstance(result["scam_type"], str)
    assert isinstance(result["signals"], list)
    assert isinstance(result["reasons"], list)
    assert isinstance(result["safe_actions"], list)
    assert isinstance(result["limitations"], str)


def test_invalid_qr_url_is_not_called_safe():
    result = analyze_url("not-a-web-url")

    assert result["risk_level"] == "unable_to_assess"


def test_non_http_qr_is_not_web_url():
    result = analyze_url("upi://pay?pa=test@example")

    assert result["risk_level"] == "unable_to_assess"


def test_same_host_cross_channel_reference():
    sms_url = "https://EXAMPLE.COM/verify"
    qr_url = "https://example.com./help"

    assert same_hostname(sms_url, qr_url)


def test_different_host_cross_channel_reference():
    sms_url = "https://example.com/help"
    qr_url = "https://other.example/help"

    assert not same_hostname(sms_url, qr_url)


def test_invalid_qr_has_no_matching_hostname():
    assert normalized_hostname(
        "plain text inside a QR"
    ) is None


def test_xai_reasons_match_observed_signals():
    result = analyze_url(
        "https://example.com/verify"
    )

    assert len(result["signals"]) == len(result["reasons"])

    for reason in result["reasons"]:
        assert isinstance(reason, str)
        assert reason.strip()
