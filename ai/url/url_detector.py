
"""
Drusti AI - Day 1 URL detector
Owner: Debashree
Date: Nov 11, 2026

Offline lexical URL checks only.
Does not fetch webpages, perform DNS lookups or prove fraud.
"""

import ipaddress
import re
from urllib.parse import urlsplit


LIMITATIONS = (
    "URL structure provides indicators only; it does "
    "not prove fraud or guarantee safety. Website "
    "content and reputation were not checked."
)

SAFE_ACTIONS = [
    "Do not enter passwords, OTPs or payment details "
    "until you independently verify the destination.",
    "Use an official app or independently verified "
    "website instead of trusting a message link.",
]

LURE_WORDS = {
    "verify",
    "verification",
    "urgent",
    "suspend",
    "suspended",
    "kyc",
    "otp",
    "password",
    "update-account",
    "claim-prize",
    "reward",
}


def unable_to_assess():
    """Return a cautious result when parsing fails."""
    return {
        "risk_level": "unable_to_assess",
        "scam_type": "unknown",
        "signals": [],
        "reasons": [],
        "safe_actions": SAFE_ACTIONS.copy(),
        "limitations": LIMITATIONS,
    }


def analyze_url(url):
    """
    Analyze the URL string without opening it.

    Input:
        url: A string such as https://example.com

    Output:
        A dictionary with risk_level, signals,
        reasons, safe_actions and limitations.
    """

    if not isinstance(url, str):
        return unable_to_assess()

    url = url.strip()

    if not url or len(url) > 2048:
        return unable_to_assess()

    # Remove control characters by rejecting the input.
    if any(ord(character) < 32 for character in url):
        return unable_to_assess()

    try:
        parsed = urlsplit(url)

        if parsed.scheme.lower() not in ("http", "https"):
            return unable_to_assess()

        # No empty host or whitespace in the authority.
        if not parsed.netloc or re.search(r"\s", parsed.netloc):
            return unable_to_assess()

        hostname = parsed.hostname

        if not hostname:
            return unable_to_assess()

        # Accessing port validates numeric ports.
        _ = parsed.port

        # Validate domain syntax for this baseline.
        host = hostname.lower().rstrip(".")

        if len(host) > 253 or not host:
            return unable_to_assess()

        # Validate DNS names unless the host is an IP.
        try:
            ipaddress.ip_address(host)
            is_ip = True
        except ValueError:
            is_ip = False

        if not is_ip:
            labels = host.split(".")

            if len(labels) < 2:
                return unable_to_assess()

            if any(
                not label
                or len(label) > 63
                or not re.fullmatch(
                    r"[a-z0-9](?:[a-z0-9-]*[a-z0-9])?",
                    label,
                )
                for label in labels
            ):
                return unable_to_assess()

    except (ValueError, TypeError):
        return unable_to_assess()

    signals = []
    reasons = []
    points = 0

    def add_signal(code, explanation, weight=1):
        nonlocal points

        signals.append(code)
        reasons.append(explanation)
        points += weight

    # Rule 1: Numeric IP address instead of DNS name.
    if is_ip:
        add_signal(
            "ip_address_host",
            "The destination uses a numeric IP address "
            "instead of a normal domain name.",
            2,
        )

    # Rule 2: User information before @ in the URL.
    if "@" in parsed.netloc:
        add_signal(
            "userinfo_present",
            "The URL contains user information before "
            "@, which may confuse the visible destination.",
            2,
        )

    # Rule 3: Punycode hostname.
    if any(
        label.startswith("xn--")
        for label in host.split(".")
    ):
        add_signal(
            "punycode_hostname",
            "The hostname contains encoded international "
            "domain characters that deserve inspection.",
        )

    # Rule 4: Many hostname components.
    if not is_ip and len(host.split(".")) >= 5:
        add_signal(
            "many_subdomains",
            "The hostname contains many subdomain levels.",
        )

    # Rule 5: Long domain name.
    if len(host) > 60:
        add_signal(
            "long_hostname",
            "The destination hostname is unusually long.",
        )

    # Rule 6: Consecutive hyphens outside punycode.
    if "--" in host and "xn--" not in host:
        add_signal(
            "repeated_hyphens",
            "The hostname contains repeated hyphens.",
        )

    # Rule 7: Suspicious words in URL path/query.
    path_query = (
        parsed.path + " " + parsed.query
    ).lower()

    matched_words = [
        word
        for word in sorted(LURE_WORDS)
        if re.search(
            r"(?<![a-z0-9])"
            + re.escape(word)
            + r"(?![a-z0-9])",
            path_query,
        )
    ]

    if matched_words:
        add_signal(
            "credential_or_urgency_words",
            "The URL path or query contains terms "
            "associated with verification, urgency "
            "or account credentials.",
        )

    # Rule 8: Multiple percent-encoded components.
    if len(re.findall(r"%[0-9a-fA-F]{2}", url)) >= 3:
        add_signal(
            "multiple_encoded_characters",
            "The URL contains several percent-encoded "
            "characters, making it harder to inspect.",
        )

    # These are heuristic concern bands, not probabilities.
    if points >= 3:
        risk = "high"
    elif points >= 1:
        risk = "medium"
    else:
        risk = "low"

    return {
        "risk_level": risk,
        "scam_type": "unknown",
        "signals": signals,
        "reasons": reasons,
        "safe_actions": SAFE_ACTIONS.copy(),
        "limitations": LIMITATIONS,
    }


if __name__ == "__main__":
    import json

    example = (
        "https://user@127.0.0.1/urgent/verify?otp=123"
    )

    result = analyze_url(example)

    print(json.dumps(result, indent=2))
