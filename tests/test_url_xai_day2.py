
import pytest

from ai.url.url_detector import (
    analyze_url,
    SIGNAL_EXPLANATIONS,
)


@pytest.mark.parametrize(
    "url, expected_signal",
    [
        (
            "https://192.0.2.10/login",
            "ip_address_host",
        ),
        (
            "https://user@bank.example/login",
            "userinfo_present",
        ),
        (
            "https://xn--pay-6ma.example/login",
            "punycode_hostname",
        ),
        (
            "https://a.b.c.d.example.com/",
            "many_subdomains",
        ),
        (
            "https://" + "a" * 61 + ".example/",
            "long_hostname",
        ),
        (
            "https://account--security.example/",
            "repeated_hyphens",
        ),
        (
            "https://bank.example/urgent/verify",
            "credential_or_urgency_words",
        ),
        (
            "https://bank.example/%61%62%63/login",
            "multiple_encoded_characters",
        ),
    ],
)
def test_signal_has_correct_explanation(
    url, expected_signal
):
    result = analyze_url(url)

    assert expected_signal in result["signals"]

    index = result["signals"].index(expected_signal)

    assert (
        result["reasons"][index]
        == SIGNAL_EXPLANATIONS[expected_signal]
    )


def test_every_signal_has_one_reason():
    result = analyze_url(
        "https://user@192.0.2.10/urgent/verify"
    )

    assert len(result["signals"]) == len(
        result["reasons"]
    )


def test_no_invented_official_domain_signal():
    result = analyze_url(
        "https://verify-bank.example/login"
    )

    assert "lookalike_authority" not in result["signals"]
    assert "verified_official_domain" not in result["signals"]


def test_six_field_contract():
    result = analyze_url(
        "https://example.com"
    )

    expected_keys = {
        "risk_level",
        "scam_type",
        "signals",
        "reasons",
        "safe_actions",
        "limitations",
    }

    assert set(result.keys()) == expected_keys


def test_low_does_not_guarantee_safety():
    result = analyze_url("https://example.com")

    assert result["risk_level"] == "low"
    assert "guarantee safety" in result[
        "limitations"
    ].lower()
