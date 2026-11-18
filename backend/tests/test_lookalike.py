
"""Drusti AI - Lookalike-domain regression tests."""

from detector_adapter import analyze_url_payload


def test_misleading_domain_detected():
    result = analyze_url_payload(
        "https://cybercrime.gov.in.fake-example.com/login"
    )

    assert result["risk_level"] != "unable_to_assess"
    assert "misleading_domain_placement" in result["signals"]


def test_official_cybercrime_domain_not_flagged():
    result = analyze_url_payload(
        "https://cybercrime.gov.in/"
    )

    assert "misleading_domain_placement" not in result["signals"]


def test_official_rbi_domain_not_flagged():
    result = analyze_url_payload(
        "https://cms.rbi.org.in/"
    )

    assert "misleading_domain_placement" not in result["signals"]


def test_unrelated_domain_not_flagged():
    result = analyze_url_payload(
        "https://example.com/"
    )

    assert "misleading_domain_placement" not in result["signals"]


def test_six_field_contract():
    result = analyze_url_payload(
        "https://cybercrime.gov.in.fake-example.com/login"
    )

    assert set(result.keys()) == {
        "risk_level",
        "scam_type",
        "signals",
        "reasons",
        "safe_actions",
        "limitations",
    }
