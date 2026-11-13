
"""
Drusti AI - Day 2 URL Integration Sample Generator

Owner: Debashree Behera
Date: November 12, 2026

Generates synthetic JSON examples using the actual
URL detector and link-analysis functions.

All examples are offline.
No network requests are performed.
"""

import json
from pathlib import Path

from ai.url.url_detector import analyze_url

from ai.url.link_analysis import (
    analyze_link_with_sender,
    analyze_message_links,
)


def main():
    samples = {
        "date": "2026-11-12",
        "owner": "Debashree Behera",
        "branch": "ai-de",
        "notes": (
            "Synthetic offline examples. "
            "Risk levels are heuristic concern bands, "
            "not proof of fraud."
        ),
        "url_endpoint_examples": [
            {
                "case": "ordinary_url",
                "request": {
                    "source": "manual",
                    "url": "https://example.com/about",
                },
                "response": analyze_url(
                    "https://example.com/about"
                ),
            },
            {
                "case": "multiple_warning_signals",
                "request": {
                    "source": "manual",
                    "url": (
                        "https://user@192.0.2.10/"
                        "urgent/verify"
                    ),
                },
                "response": analyze_url(
                    "https://user@192.0.2.10/"
                    "urgent/verify"
                ),
            },
            {
                "case": "invalid_port",
                "request": {
                    "source": "manual",
                    "url": "https://example.com:99999",
                },
                "response": analyze_url(
                    "https://example.com:99999"
                ),
            },
        ],
        "local_helper_examples": [
            {
                "case": "sender_domain_clue",
                "sender": "alerts@bank.example",
                "url": "https://verify.other.example",
                "result": analyze_link_with_sender(
                    "https://verify.other.example",
                    "alerts@bank.example",
                ),
            },
            {
                "case": "sms_link_extraction",
                "text": (
                    "Verify at "
                    "https://bank.example/urgent/verify"
                ),
                "results": analyze_message_links(
                    "Verify at "
                    "https://bank.example/urgent/verify"
                ),
            },
        ],
    }

    destination = Path(
        "docs/debashree/url_day2_samples.json"
    )

    destination.parent.mkdir(
        parents=True,
        exist_ok=True,
    )

    destination.write_text(
        json.dumps(samples, indent=2),
        encoding="utf-8",
    )

    print("JSON evidence created:")
    print(destination)


if __name__ == "__main__":
    main()
