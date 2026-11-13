
"""
Drusti AI - Day 2 URL Parsing Tests

Owner: Debashree Behera
Date: November 12, 2026

Tests malformed URLs, valid URLs, unsupported schemes,
invalid ports, whitespace and response structure.

All tests are offline.
No network requests are performed.
"""

import pytest

from ai.url.url_detector import analyze_url


INVALID_URLS = [
    "",
    "example.com",
    "ftp://example.com",
    "javascript:alert(1)",
    "https://",
    "https://bad host.example",
    "https://example.com:99999",
    "https://example.com:0",
    "https://example.com:-1",
    "https://example..com",
    "https://[2001:db8::1",
    "https://example.com/" + "a" * 2100,
    "https://example.com\\@bad.example",
    "https://example.com\n",
]


VALID_URLS = [
    "https://example.com",
    " https://example.com ",
    "http://192.0.2.10/test",
    "https://[2001:db8::1]/",
    "https://xn--pay-6ma.example/login",
    "https://www.example.com:443/page",
]


@pytest.mark.parametrize("url", INVALID_URLS)
def test_invalid_url_is_unable_to_assess(url):
    result = analyze_url(url)

    assert result["risk_level"] == "unable_to_assess"
    assert result["signals"] == []
    assert result["reasons"] == []


@pytest.mark.parametrize("url", VALID_URLS)
def test_valid_url_can_be_analyzed(url):
    result = analyze_url(url)

    assert result["risk_level"] in {
        "low",
        "medium",
        "high",
    }

    assert isinstance(result["signals"], list)
    assert isinstance(result["reasons"], list)


def test_invalid_url_keeps_six_fields():
    result = analyze_url(
        "https://example.com:99999"
    )

    assert set(result.keys()) == {
        "risk_level",
        "scam_type",
        "signals",
        "reasons",
        "safe_actions",
        "limitations",
    }


def test_no_official_domain_claim_for_invalid_url():
    result = analyze_url("https://")

    assert "lookalike_authority" not in result["signals"]
