
"""
Drusti AI - Day 4 URL / XAI Edge-Case Audit
Owner: Debashree Behera
Date: November 14, 2026

Offline synthetic audit.
No URL is opened, fetched, or contacted.
Results are not real-world phishing accuracy.
"""

import csv
import json
from collections import Counter
from pathlib import Path

from ai.url.url_detector import analyze_url
from ai.url.link_analysis import analyze_message_links


OUTPUT_DIR = Path("docs/debashree")

EXPECTED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}

# These categories describe the design of the synthetic
# examples, not verified real-world fraud labels.

CASES = [
    ("D01", "ordinary", "manual",
     "https://example.com/about"),
    ("D02", "ordinary", "manual",
     "https://example.com/contact"),
    ("D03", "ordinary", "manual",
     "https://docs.example.com/guide"),
    ("D04", "ordinary", "manual",
     "https://example.com/verify"),
    ("D05", "ordinary", "manual",
     "https://example.com/password"),
    ("D06", "ordinary", "manual",
     "https://a.b.c.d.example.com/help"),
    ("D07", "ordinary", "manual",
     "https://example.com/%61%62%63"),
    ("D08", "ordinary", "manual",
     "https://example.com/faq"),

    ("D09", "suspicious_style", "manual",
     "http://192.0.2.10/urgent/verify"),
    ("D10", "suspicious_style", "manual",
     "https://user@other.example/login"),
    ("D11", "suspicious_style", "manual",
     "https://account--security.example/verify"),
    ("D12", "suspicious_style", "manual",
     "https://xn--pay-6ma.example/login"),
    ("D13", "suspicious_style", "manual",
     "https://a.b.c.d.example.com/urgent"),
    ("D14", "suspicious_style", "manual",
     "https://other.example/claim-prize"),

    ("D15", "invalid", "manual",
     "https://"),
    ("D16", "invalid", "manual",
     "ftp://example.com"),
    ("D17", "invalid", "manual",
     "https://bad host.example"),
    ("D18", "invalid", "manual",
     "https://example.com:99999"),

    ("D19", "ordinary", "qr",
     "https://example.com/help"),
    ("D20", "suspicious_style", "email",
     "https://verify.other.example/urgent"),
]


def audit_one(case_id, category, source, url):
    if source == "email":
        body = f"Review this URL: {url}"
        extracted = analyze_message_links(
            body, sender="alerts@bank.example"
        )

        if len(extracted) != 1:
            raise AssertionError(
                f"{case_id}: expected one extracted URL"
            )

        result = extracted[0]["analysis"]
    else:
        result = analyze_url(url)

    signals = result["signals"]
    reasons = result["reasons"]

    contract_ok = (
        set(result.keys()) == EXPECTED_FIELDS
        and result["risk_level"] in {
            "low", "medium", "high",
            "unable_to_assess"
        }
        and isinstance(signals, list)
        and isinstance(reasons, list)
        and isinstance(result["safe_actions"], list)
        and isinstance(result["limitations"], str)
        and len(signals) == len(reasons)
    )

    if category == "invalid":
        review_flag = (
            "check_invalid_handling"
            if result["risk_level"] != "unable_to_assess"
            else "none"
        )
    elif category == "ordinary":
        review_flag = (
            "possible_false_positive"
            if result["risk_level"] in {"medium", "high"}
            else "none"
        )
    else:
        review_flag = (
            "possible_missed_warning"
            if result["risk_level"] == "low"
            else "none"
        )

    return {
        "id": case_id,
        "category": category,
        "source": source,
        "url": url,
        "risk_level": result["risk_level"],
        "signals": signals,
        "reasons": reasons,
        "contract_ok": contract_ok,
        "review_flag": review_flag,
    }


def main():
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    records = [
        audit_one(*case) for case in CASES
    ]

    csv_path = OUTPUT_DIR / "day4_url_audit.csv"
    json_path = OUTPUT_DIR / "day4_url_audit.json"

    with csv_path.open(
        "w", newline="", encoding="utf-8"
    ) as file:
        writer = csv.writer(file)
        writer.writerow([
            "id", "category", "source", "url",
            "risk_level", "signals", "reasons",
            "contract_ok", "review_flag"
        ])

        for record in records:
            writer.writerow([
                record["id"],
                record["category"],
                record["source"],
                record["url"],
                record["risk_level"],
                json.dumps(record["signals"]),
                json.dumps(record["reasons"]),
                record["contract_ok"],
                record["review_flag"],
            ])

    json_path.write_text(
        json.dumps(records, indent=2),
        encoding="utf-8",
    )

    counts = Counter(
        record["risk_level"] for record in records
    )

    review_cases = [
        record for record in records
        if record["review_flag"] != "none"
    ]

    print("Drusti AI - Day 4 URL Audit")
    print("---------------------------")
    print("Total cases:", len(records))
    print("High:", counts["high"])
    print("Medium:", counts["medium"])
    print("Low:", counts["low"])
    print("Unable to assess:", counts["unable_to_assess"])

    print(
        "Contract checks:",
        sum(record["contract_ok"] for record in records),
        "/", len(records),
    )

    print("Cases requiring review:")
    for record in review_cases:
        print(
            record["id"],
            record["review_flag"],
            record["risk_level"],
        )

    print("CSV:", csv_path)
    print("JSON:", json_path)
    print()
    print(
        "Synthetic audit only. Review flags are "
        "not verified ground-truth classification."
    )

    if not all(r["contract_ok"] for r in records):
        raise SystemExit(
            "FAIL: At least one result broke the six-field contract"
        )


if __name__ == "__main__":
    main()
