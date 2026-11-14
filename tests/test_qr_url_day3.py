
"""
Drusti AI - Day 3 QR-decoded URL compatibility tests
Owner: Debashree Behera
Date: November 13, 2026

These tests simulate strings produced by a QR decoder.

They do not scan QR codes, open links, or access networks.
"""

import pytest

from ai.url.url_detector import analyze_url


EXPECTED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


@pytest.mark.parametrize(
    "decoded_text",
    [
        "https://example.com",
        "https://example.com/about",
        "http://192.0.2.10/login",
        "https://user@192.0.2.10/urgent/verify",
        "https://a.b.c.d.example.com/page",
        "https://xn--pay-6ma.example/login",
        "https://example.com/%61%62%63/login",
        " https://example.com/about ",
    ],
)
def test_qr_decoded_url_preserves_contract(decoded_text):
    result = analyze_url(decoded_text)

    assert set(result.keys()) == EXPECTED_FIELDS
    assert result["risk_level"] in {
        "low",
        "medium",
        "high",
    }

    assert isinstance(result["signals"], list)
    assert isinstance(result["reasons"], list)
    assert isinstance(result["safe_actions"], list)
    assert isinstance(result["limitations"], str)

    assert len(result["signals"]) == len(
        result["reasons"]
    )


@pytest.mark.parametrize(
    "decoded_text",
    [
        "",
        "Plain QR text without a URL",
        "mailto:person@example.com",
        "tel:+1234567890",
        "javascript:alert(1)",
        "ftp://example.com/file",
        "https://",
        "https://bad host.example",
        "https://example.com:99999",
        "https://example.com/" + "a" * 2100,
        None,
        123,
    ],
)
def test_non_url_qr_content_is_unable_to_assess(
    decoded_text,
):
    result = analyze_url(decoded_text)

    assert result["risk_level"] == "unable_to_assess"
    assert set(result.keys()) == EXPECTED_FIELDS
    assert result["signals"] == []
    assert result["reasons"] == []


def test_qr_url_with_ip_host_has_evidence():
    result = analyze_url(
        "http://192.0.2.10/login"
    )

    assert "ip_address_host" in result["signals"]


def test_qr_url_with_userinfo_has_evidence():
    result = analyze_url(
        "https://user@example.com@other.example/login"
    )

    assert "userinfo_present" in result["signals"]


def test_qr_result_does_not_claim_verified_safety():
    result = analyze_url(
        "https://example.com/about"
    )

    assert "guarantee safety" in (
        result["limitations"].lower()
    )


def test_qr_result_does_not_invent_official_domain():
    result = analyze_url(
        "https://verify-bank.example/login"
    )

    assert "verified_official_domain" not in (
        result["signals"]
    )

    assert "lookalike_authority" not in (
        result["signals"]
    )
