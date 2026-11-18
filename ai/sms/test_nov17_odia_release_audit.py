
"""November 17 Odia release-contract tests."""

import csv
from pathlib import Path

import pytest

from ai.sms.odia_rules import analyze_odia


ROOT = Path(__file__).resolve().parents[2]

CSV_PATH = (
    ROOT / "docs" / "shakti"
    / "nov16_odia_holdout_cases.csv"
)

FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


def load_cases():
    with CSV_PATH.open(
        encoding="utf-8-sig", newline=""
    ) as handle:
        return list(csv.DictReader(handle))


@pytest.mark.parametrize(
    "row",
    load_cases(),
    ids=lambda row: row["id"],
)
def test_synthetic_case_contract(row):
    result = analyze_odia(
        row["text"],
        source=row["channel"],
    )

    assert set(result) == FIELDS
    assert result["risk_level"] in {
        "low",
        "medium",
        "high",
        "unable_to_assess",
    }
    assert isinstance(result["signals"], list)
    assert isinstance(result["reasons"], list)
    assert isinstance(result["safe_actions"], list)
    assert isinstance(result["limitations"], str)
    assert result["limitations"]


def test_empty_input_is_uncertain():
    result = analyze_odia("", "sms")
    assert result["risk_level"] == "unable_to_assess"
    assert result["signals"] == []


def test_english_only_input_is_uncertain():
    result = analyze_odia(
        "Never share your OTP.",
        "sms",
    )
    assert result["risk_level"] == "unable_to_assess"
    assert result["signals"] == []


def test_invalid_channel_is_rejected():
    with pytest.raises(ValueError):
        analyze_odia("Test", "whatsapp")


def test_oversized_input_is_rejected():
    with pytest.raises(ValueError):
        analyze_odia("A" * 5001, "sms")


def test_non_string_input_is_rejected():
    with pytest.raises(ValueError):
        analyze_odia(None, "sms")
