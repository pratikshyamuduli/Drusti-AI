
"""
Nov 15 — Curated-domain lookalike tests.
Synthetic domains only.
"""

import pytest

from ai.url.lookalike_reference import (
    compare_with_curated_domain,
)


@pytest.mark.parametrize(
    "url,expected_status",
    [
        (
            "https://bank.example",
            "reference_host_match",
        ),
        (
            "https://login.bank.example",
            "reference_host_match",
        ),
        (
            "https://bank.example/verify",
            "reference_host_match",
        ),
        (
            "https://bank.example/password",
            "reference_host_match",
        ),
        (
            "https://bank.example.attacker.example",
            "review",
        ),
        (
            "https://other.bank.example.attacker.example",
            "review",
        ),
        (
            "https://bank-example.example",
            "not_matched",
        ),
        (
            "https://unrelated.example",
            "not_matched",
        ),
        (
            "ftp://bank.example",
            "unable_to_assess",
        ),
        (
            "https://",
            "unable_to_assess",
        ),
    ],
)
def test_curated_domain_comparison(url, expected_status):
    result = compare_with_curated_domain(
        url,
        "bank.example",
    )

    assert result["status"] == expected_status


def test_unmatched_domain_is_not_proven_fraud():
    result = compare_with_curated_domain(
        "https://unrelated.example",
        "bank.example",
    )

    assert result["signal"] is None


def test_trap_has_explainable_signal():
    result = compare_with_curated_domain(
        "https://bank.example.attacker.example",
        "bank.example",
    )

    assert result["signal"] == (
        "misleading_domain_placement"
    )


def test_invalid_reference_domain():
    result = compare_with_curated_domain(
        "https://bank.example",
        "invalid domain",
    )

    assert result["status"] == "unable_to_assess"
