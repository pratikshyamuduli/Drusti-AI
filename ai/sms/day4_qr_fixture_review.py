
"""
Drusti AI — QR Payload Fixture Review
Owner: Shakti
Date: November 14, 2026

This script reviews the types of synthetic decoded
QR payloads. It does not operate a camera,
visit websites, send payments, or call the API.
"""

import csv
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[2]
FIXTURES = ROOT / "docs" / "shakti" / "qr_payload_review.csv"


def classify_payload(value):
    if not isinstance(value, str):
        return "unsupported"

    value = value.strip()

    if not value:
        return "empty"

    lower = value.lower()

    if lower.startswith("upi://"):
        return "upi_uri"

    if lower.startswith("mailto:"):
        return "non_http_uri"

    if lower.startswith(("http://", "https://")):
        try:
            parsed = urlsplit(value)
            if parsed.hostname:
                return "http_url"
        except ValueError:
            pass

        return "malformed_url"

    return "plain_text"


def main():
    with FIXTURES.open(
        "r", encoding="utf-8", newline=""
    ) as file:
        cases = list(csv.DictReader(file))

    passed = 0

    for case in cases:
        actual = classify_payload(case["payload"])

        expected_type = case["payload_type"]

        if expected_type == "https_url":
            expected = "http_url"
        else:
            expected = expected_type

        ok = actual == expected

        status = "PASS" if ok else "REVIEW"

        if ok:
            passed += 1

        print(
            f"{case['id']}: {status} "
            f"(expected={expected}, actual={actual})"
        )

    print()
    print(f"Fixture checks passed: {passed}/{len(cases)}")
    print(
        "NOTE: This verifies fixture classification only, "
        "not QR camera or backend routing."
    )


if __name__ == "__main__":
    main()
