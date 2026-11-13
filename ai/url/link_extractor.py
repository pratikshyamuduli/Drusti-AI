
"""
Drusti AI - Link extraction
Owner: Debashree Behera
Date: November 12, 2026

Extract HTTP/HTTPS URL candidates from
manually supplied SMS and email text.

This module never opens the URLs.
"""

import re


MAX_TEXT_LENGTH = 5000

URL_PATTERN = re.compile(
    r"""https?://[^\s<>"'`]+""",
    re.IGNORECASE,
)


def clean_candidate(candidate):
    """
    Remove common surrounding punctuation.

    Preserve URL content that may be meaningful.
    """

    candidate = candidate.rstrip(".,;:!?")

    # Remove unmatched closing punctuation.
    pairs = [
        ("(", ")"),
        ("[", "]"),
        ("{", "}"),
    ]

    for opening, closing in pairs:
        while (
            candidate.endswith(closing)
            and candidate.count(closing)
            > candidate.count(opening)
        ):
            candidate = candidate[:-1]

    candidate = candidate.rstrip(".,;:!?")

    return candidate


def extract_urls(text):
    """
    Extract unique HTTP/HTTPS URL candidates.

    Input:
        SMS or email body as a string.

    Output:
        List of URL strings, preserving order.

    Important:
        Candidate extraction is not the same as
        successful URL validation.

        Each candidate must still be analyzed
        with analyze_url().
    """

    if not isinstance(text, str):
        return []

    if not text or len(text) > MAX_TEXT_LENGTH:
        return []

    matches = URL_PATTERN.findall(text)

    urls = []
    seen = set()

    for match in matches:
        cleaned = clean_candidate(match)

        if cleaned and cleaned not in seen:
            seen.add(cleaned)
            urls.append(cleaned)

    return urls


if __name__ == "__main__":
    example = (
        "Read https://example.com/about. "
        "Check (https://bank-check.example/verify). "
        "Read https://example.com/about again."
    )

    print(extract_urls(example))
