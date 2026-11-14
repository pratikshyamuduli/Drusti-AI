
"""
Drusti AI - Day 3 URL Evaluation
Owner: Debashree Behera
Date: November 13, 2026

Offline illustrative evaluation only.

These are synthetic URL structures.
Results are NOT real-world accuracy estimates.

No websites are visited.
"""

import json
from pathlib import Path

from ai.url.url_detector import analyze_url


CASES = [
    {
        "id": "B01",
        "category": "benign_style",
        "url": "https://example.com/about",
        "note": "Ordinary informational page.",
    },
    {
        "id": "B02",
        "category": "benign_style",
        "url": "https://example.com/contact",
        "note": "Ordinary contact page.",
    },
    {
        "id": "B03",
        "category": "benign_style",
        "url": "https://docs.example.com/guide",
        "note": "Documentation subdomain.",
    },
    {
        "id": "B04",
        "category": "benign_style",
        "url": "https://example.com/products",
        "note": "Ordinary product listing.",
    },
    {
        "id": "B05",
        "category": "benign_style",
        "url": "https://example.com/verify",
        "note": "Legitimate-style verification path.",
    },
    {
        "id": "B06",
        "category": "benign_style",
        "url": "https://example.com/password",
        "note": "Legitimate-style password help path.",
    },
    {
        "id": "B07",
        "category": "benign_style",
        "url": "https://a.b.c.d.example.com/help",
        "note": "Deep but possibly legitimate subdomains.",
    },
    {
        "id": "B08",
        "category": "benign_style",
        "url": "https://example.com/%61%62%63",
        "note": "Encoded characters can occur legitimately.",
    },
    {
        "id": "S01",
        "category": "suspicious_style",
        "url": "http://192.0.2.10/urgent/verify",
        "note": "IP-host and urgency indicators.",
    },
    {
        "id": "S02",
        "category": "suspicious_style",
        "url": "https://user@other.example/login",
        "note": "User information before @.",
    },
    {
        "id": "S03",
        "category": "suspicious_style",
        "url": "https://account--security.example/verify",
        "note": "Repeated hyphens and lure words.",
    },
    {
        "id": "S04",
        "category": "suspicious_style",
        "url": "https://xn--pay-6ma.example/login",
        "note": "Encoded international hostname.",
    },
    {
        "id": "S05",
        "category": "suspicious_style",
        "url": "https://a.b.c.d.example.com/urgent",
        "note": "Multiple subdomains and urgency word.",
    },
    {
        "id": "S06",
        "category": "suspicious_style",
        "url": "https://other.example/claim-prize",
        "note": "Prize-related URL path.",
    },
    {
        "id": "S07",
        "category": "suspicious_style",
        "url": "https://other.example/%61%62%63/verify",
        "note": "Encoding and lure-word indicators.",
    },
    {
        "id": "S08",
        "category": "suspicious_style",
        "url": "https://example.com",
        "note": "Deliberate no-signal counterexample.",
    },
    {
        "id": "I01",
        "category": "invalid",
        "url": "https://",
        "note": "Missing hostname.",
    },
    {
        "id": "I02",
        "category": "invalid",
        "url": "ftp://example.com",
        "note": "Unsupported scheme.",
    },
    {
        "id": "I03",
        "category": "invalid",
        "url": "https://bad host.example",
        "note": "Embedded space.",
    },
    {
        "id": "I04",
        "category": "invalid",
        "url": "https://example.com:99999",
        "note": "Invalid port.",
    },
]


def main():
    records = []

    for case in CASES:
        analysis = analyze_url(case["url"])

        record = {
            **case,
            "risk_level": analysis["risk_level"],
            "signals": analysis["signals"],
            "reasons": analysis["reasons"],
        }

        records.append(record)

    output_dir = Path("docs/debashree")
    output_dir.mkdir(parents=True, exist_ok=True)

    output_file = (
        output_dir / "day3_evaluation_results.json"
    )

    output_file.write_text(
        json.dumps(records, indent=2),
        encoding="utf-8",
    )

    counts = {}

    for record in records:
        risk = record["risk_level"]
        counts[risk] = counts.get(risk, 0) + 1

    print("Drusti AI Day 3 Evaluation")
    print("--------------------------")
    print("Total synthetic cases:", len(records))

    for risk in sorted(counts):
        print(f"{risk}: {counts[risk]}")

    print()
    print("Potential false-positive review cases:")

    for record in records:
        if (
            record["category"] == "benign_style"
            and record["risk_level"]
            in {"medium", "high"}
        ):
            print(
                record["id"],
                record["risk_level"],
                record["signals"],
            )

    print()
    print("Potential missed-warning review cases:")

    for record in records:
        if (
            record["category"] == "suspicious_style"
            and record["risk_level"] == "low"
        ):
            print(
                record["id"],
                record["risk_level"],
            )

    print()
    print("Results saved to:", output_file)
    print(
        "Note: Categories are illustrative, "
        "not verified real-world labels."
    )


if __name__ == "__main__":
    main()
