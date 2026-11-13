
"""
Drusti AI - Day 2 Link Analysis Tests

Owner: Debashree Behera
Date: November 12, 2026

Tests:
1. Sender email domain extraction
2. Sender and destination hostname comparison
3. Sender-domain mismatch detection
4. Invalid URL handling
5. SMS/email multiple-link analysis
6. Duplicate URL handling

All tests are offline.
No real emails or websites are accessed.
"""

import pytest

from ai.url.link_analysis import (
    sender_domain_from_address,
    hostname_matches_sender,
    analyze_link_with_sender,
    analyze_message_links,
)


EXPECTED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


# --------------------------------------------------
# 1. Sender email domain extraction
# --------------------------------------------------

@pytest.mark.parametrize(
    "sender, expected",
    [
        ("alerts@bank.example", "bank.example"),
        ("support@company.example", "company.example"),
        ("User <alerts@bank.example>", "bank.example"),
    ],
)
def test_sender_domain_extraction(sender, expected):
    result = sender_domain_from_address(sender)

    assert result == expected


@pytest.mark.parametrize(
    "sender",
    [
        "",
        "not-an-email",
        "alerts@@bank.example",
    ],
)
def test_invalid_sender_returns_none(sender):
    result = sender_domain_from_address(sender)

    assert result is None


# --------------------------------------------------
# 2. Sender and destination hostname comparison
# --------------------------------------------------

@pytest.mark.parametrize(
    "link_host, sender_domain, expected",
    [
        (
            "bank.example",
            "bank.example",
            True,
        ),
        (
            "verify.bank.example",
            "bank.example",
            True,
        ),
        (
            "other.example",
            "bank.example",
            False,
        ),
        (
            "notbank.example",
            "bank.example",
            False,
        ),
    ],
)
def test_hostname_matches_sender(
    link_host,
    sender_domain,
    expected,
):
    result = hostname_matches_sender(
        link_host,
        sender_domain,
    )

    assert result is expected


# --------------------------------------------------
# 3. Single URL analysis with sender information
# --------------------------------------------------

def test_matching_sender_domain_does_not_add_mismatch():
    result = analyze_link_with_sender(
        "https://bank.example/login",
        "alerts@bank.example",
    )

    assert result["risk_level"] != "unable_to_assess"

    assert (
        "sender_domain_mismatch"
        not in result["signals"]
    )

    assert set(result.keys()) == EXPECTED_FIELDS


def test_mismatching_sender_domain_adds_signal():
    result = analyze_link_with_sender(
        "https://verify.other.example/login",
        "alerts@bank.example",
    )

    assert (
        "sender_domain_mismatch"
        in result["signals"]
    )

    assert any(
        "destination hostname" in reason
        for reason in result["reasons"]
    )

    assert set(result.keys()) == EXPECTED_FIELDS


def test_missing_sender_keeps_normal_url_analysis():
    result = analyze_link_with_sender(
        "https://example.com/about"
    )

    assert (
        "sender_domain_mismatch"
        not in result["signals"]
    )

    assert set(result.keys()) == EXPECTED_FIELDS


def test_invalid_url_is_not_assessed():
    result = analyze_link_with_sender(
        "https://",
        "alerts@bank.example",
    )

    assert result["risk_level"] == "unable_to_assess"

    assert (
        "sender_domain_mismatch"
        not in result["signals"]
    )


def test_mismatch_adds_sender_limitation():
    result = analyze_link_with_sender(
        "https://verify.other.example/login",
        "alerts@bank.example",
    )

    assert (
        "not been authenticated"
        in result["limitations"]
    )


# --------------------------------------------------
# 4. SMS/email message link analysis
# --------------------------------------------------

def test_message_with_multiple_links():
    message = (
        "Visit https://example.com/about "
        "or https://other.example/login"
    )

    results = analyze_message_links(message)

    assert len(results) == 2

    for item in results:
        assert "url" in item
        assert "analysis" in item

        assert isinstance(item["url"], str)

        assert set(
            item["analysis"].keys()
        ) == EXPECTED_FIELDS


def test_message_without_links_returns_empty_list():
    message = "Hello, your account has been updated."

    results = analyze_message_links(message)

    assert results == []


def test_duplicate_links_are_not_repeated():
    message = (
        "Visit https://example.com/about "
        "and again https://example.com/about"
    )

    results = analyze_message_links(message)

    assert len(results) == 1

    assert (
        results[0]["url"]
        == "https://example.com/about"
    )


# --------------------------------------------------
# 5. Sender information in message analysis
# --------------------------------------------------

def test_message_analysis_accepts_sender():
    message = (
        "Please verify your account at "
        "https://verify.other.example/login"
    )

    results = analyze_message_links(
        message,
        sender="alerts@bank.example",
    )

    assert len(results) == 1

    assert (
        "sender_domain_mismatch"
        in results[0]["analysis"]["signals"]
    )


# --------------------------------------------------
# 6. Response structure validation
# --------------------------------------------------

def test_message_results_preserve_six_field_structure():
    message = (
        "Visit https://example.com/about"
    )

    results = analyze_message_links(message)

    assert len(results) == 1

    analysis = results[0]["analysis"]

    assert set(analysis.keys()) == EXPECTED_FIELDS

    assert isinstance(analysis["signals"], list)
    assert isinstance(analysis["reasons"], list)
    assert isinstance(analysis["safe_actions"], list)
    assert isinstance(analysis["limitations"], str)
