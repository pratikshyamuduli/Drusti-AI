
"""
Drusti AI — Nov 16 lookalike hardening.

Synthetic reference domains only.
No live site visits.
"""

import pytest

from ai.url.lookalike_reference import (
    compare_with_curated_domain,
)


@pytest.mark.parametrize(
    "case_id,url,expected_status,expected_signal",
    [
        (
            "L01",
            "https://bank.example",
            "reference_host_match",
            None,
        ),
        (
            "L02",
            "https://login.bank.example",
            "reference_host_match",
            None,
        ),
        (
            "L03",
            "https://bank.example/verify",
            "reference_host_match",
            None,
        ),
        (
            "L04",
            "https://bank.example/password",
            "reference_host_match",
            None,
        ),
        (
            "L05",
            "https://bank.example.attacker.example",
            "review",
            "misleading_domain_placement",
        ),
        (
            "L06",
            "https://other.bank.example.attacker.example",
            "review",
            "misleading_domain_placement",
        ),
        (
            "L07",
            "https://bank-example.example",
            "not_matched",
            None,
        ),
        (
            "L08",
            "https://secure-bank.example",
            "not_matched",
            None,
        ),
        (
            "L09",
            "https://unrelated.example",
            "not_matched",
            None,
        ),
        (
            "L10",
            "https://",
            "unable_to_assess",
            None,
        ),
    ],
)
def test_lookalike_matrix(
    case_id, url, expected_status, expected_signal
):
    result = compare_with_curated_domain(
        url, "bank.example"
    )

    assert result["status"] == expected_status, case_id
    assert result["signal"] == expected_signal, case_id

    assert isinstance(result["reason"], str)
    assert result["reason"].strip()


def test_legitimate_verify_path_not_lookalike():
    result = compare_with_curated_domain(
        "https://bank.example/verify",
        "bank.example",
    )

    assert result["signal"] is None


def test_legitimate_password_path_not_lookalike():
    result = compare_with_curated_domain(
        "https://bank.example/password",
        "bank.example",
    )

    assert result["signal"] is None


def test_subdomain_trap_has_observed_reason():
    result = compare_with_curated_domain(
        "https://bank.example.attacker.example",
        "bank.example",
    )

    assert result["status"] == "review"
    assert result["signal"] is not None
    assert "reference domain text" in result["reason"].lower()


def test_unrelated_host_not_declared_impersonation():
    result = compare_with_curated_domain(
        "https://unrelated.example",
        "bank.example",
    )

    assert result["status"] == "not_matched"
    assert result["signal"] is None
    assert "does not establish" in result["reason"].lower()
