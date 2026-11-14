
"""
Drusti AI - Day 3 URL regression and edge-case tests
Owner: Debashree Behera
Date: November 13, 2026

Tests existing URL and SMS/email helpers.
No networking or real personal data.
"""

import pytest

from ai.url.url_detector import (
    analyze_url,
    SIGNAL_EXPLANATIONS,
)

from ai.url.link_extractor import extract_urls

from ai.url.link_analysis import (
    analyze_link_with_sender,
    analyze_message_links,
    hostname_matches_sender,
)


EXPECTED_FIELDS = {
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
        "https://example.com",
        "https://example.com/verify",
        "http://192.0.2.10/login",
        "https://user@other.example/login",
        "https://a.b.c.d.example.com/",
    ],
)
def test_url_contract_is_unchanged(url):
    result = analyze_url(url)

    assert set(result.keys()) == EXPECTED_FIELDS
    assert len(result["signals"]) == len(
        result["reasons"]
    )


def test_signal_explanations_match_triggered_evidence():
    result = analyze_url(
        "https://user@192.0.2.10/urgent/verify"
    )

    for signal, reason in zip(
        result["signals"],
        result["reasons"],
    ):
        assert reason == SIGNAL_EXPLANATIONS[signal]


@pytest.mark.parametrize(
    "url",
    [
        "",
        "https://",
        "ftp://example.com",
        "https://bad host.example",
        "https://example.com:99999",
    ],
)
def test_invalid_url_fails_safely(url):
    result = analyze_url(url)

    assert result["risk_level"] == "unable_to_assess"
    assert set(result.keys()) == EXPECTED_FIELDS


def test_duplicate_links_extracted_once():
    message = (
        "See https://example.com/about. "
        "Again https://example.com/about."
    )

    result = extract_urls(message)

    assert result == [
        "https://example.com/about"
    ]


def test_multiple_message_links_keep_separate_results():
    message = (
        "First: https://example.com/about "
        "Second: https://other.example/verify"
    )

    result = analyze_message_links(message)

    assert len(result) == 2

    for item in result:
        assert set(item.keys()) == {
            "url",
            "analysis",
        }
        assert set(
            item["analysis"].keys()
        ) == EXPECTED_FIELDS


def test_message_without_url_returns_empty_results():
    result = analyze_message_links(
        "Your appointment is confirmed."
    )

    assert result == []


def test_sender_mismatch_does_not_force_high():
    result = analyze_link_with_sender(
        "https://other.example/about",
        sender="alerts@bank.example",
    )

    assert result["risk_level"] == "medium"

    assert "sender_domain_mismatch" in (
        result["signals"]
    )


def test_matching_sender_adds_no_mismatch():
    result = analyze_link_with_sender(
        "https://portal.bank.example/about",
        sender="alerts@bank.example",
    )

    assert "sender_domain_mismatch" not in (
        result["signals"]
    )


def test_missing_sender_adds_no_mismatch():
    result = analyze_link_with_sender(
        "https://other.example/about"
    )

    assert "sender_domain_mismatch" not in (
        result["signals"]
    )


def test_subdomain_boundary_is_respected():
    assert hostname_matches_sender(
        "login.bank.example",
        "bank.example",
    )

    assert not hostname_matches_sender(
        "fakebank.example",
        "bank.example",
    )


def test_long_message_returns_no_extracted_urls():
    long_message = (
        "a" * 5001
        + " https://example.com"
    )

    assert extract_urls(long_message) == []


def test_invalid_message_types_are_handled():
    assert analyze_message_links(None) == []
    assert analyze_message_links(123) == []


def test_sender_warning_is_not_authentication_proof():
    result = analyze_link_with_sender(
        "https://thirdparty.example/about",
        sender="alerts@bank.example",
    )

    assert "not been authenticated" in (
        result["limitations"]
    )


def test_low_rating_is_not_safety_certification():
    result = analyze_url(
        "https://example.com/about"
    )

    assert result["risk_level"] == "low"

    assert "guarantee safety" in (
        result["limitations"].lower()
    )
