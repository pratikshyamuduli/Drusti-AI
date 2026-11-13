
"""
Drusti AI - URL Detector
Owner: Debashree Behera
Updated: November 12, 2026

Offline URL structure analysis only.
No HTTP requests, DNS queries or webpage downloads.
"""

import ipaddress
import re
from urllib.parse import urlsplit


MAX_URL_LENGTH = 2048

LIMITATIONS = (
    "URL structure provides indicators only. "
    "Results do not prove fraud or guarantee safety. "
    "Website content, reputation and ownership "
    "were not checked."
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

# Each signal has exactly one fixed explanation.
SIGNAL_EXPLANATIONS = {
    "ip_address_host": (
        "The destination uses a numeric IP address "
        "instead of a normal domain name."
    ),
    "userinfo_present": (
        "The URL contains user information before "
        "@, which may confuse the visible destination."
    ),
    "punycode_hostname": (
        "The hostname contains encoded international "
        "domain characters that deserve inspection."
    ),
    "many_subdomains": (
        "The hostname contains many subdomain levels."
    ),
    "long_hostname": (
        "The destination hostname is unusually long."
    ),
    "repeated_hyphens": (
        "The hostname contains repeated hyphens."
    ),
    "credential_or_urgency_words": (
        "The URL path or query contains terms "
        "associated with verification, urgency "
        "or account credentials."
    ),
    "multiple_encoded_characters": (
        "The URL contains several percent-encoded "
        "characters, making it harder to inspect."
    ),
}


def unable_to_assess():
    """Return the agreed six-field API response."""
    return {
        "risk_level": "unable_to_assess",
        "scam_type": "unknown",
        "signals": [],
        "reasons": [],
        "safe_actions": SAFE_ACTIONS.copy(),
        "limitations": LIMITATIONS,
    }


def parse_http_url(url):
    """
    Validate a URL without visiting it.

    Return (parsed_url, normalized_host, is_ip)
    for a valid HTTP/HTTPS URL.

    Return None for invalid or unsupported input.
    """

    if not isinstance(url, str):
        return None

    if not url or len(url) > MAX_URL_LENGTH:
        return None

    # Allow ordinary outer spaces, but not embedded
    # whitespace or control characters.
    cleaned = url.strip(" ")

    if not cleaned:
        return None

    if any(char.isspace() or ord(char) < 32
           for char in cleaned):
        return None

    # Backslashes can create misleading URL
    # interpretations across different clients.
    if "\\" in cleaned:
        return None

    try:
        parsed = urlsplit(cleaned)

        if parsed.scheme.lower() not in ("http", "https"):
            return None

        if not parsed.netloc:
            return None

        hostname = parsed.hostname

        if not hostname:
            return None

        port = parsed.port

        if port is not None and not (1 <= port <= 65535):
            return None

        # Convert internationalized domains to
        # ASCII representation using built-in IDNA.
        host = hostname.encode("idna").decode("ascii").lower()

        host = host.rstrip(".")

        if not host or len(host) > 253:
            return None

        # Check whether the hostname is IPv4 or IPv6.
        try:
            ipaddress.ip_address(host)
            is_ip = True

        except ValueError:
            is_ip = False

        if not is_ip:
            labels = host.split(".")

            # This MVP does not analyze single-label
            # internal hostnames such as localhost.
            if len(labels) < 2:
                return None

            for label in labels:
                if not label or len(label) > 63:
                    return None

                valid_label = re.fullmatch(
                    r"[a-z0-9](?:[a-z0-9-]*[a-z0-9])?",
                    label,
                )

                if valid_label is None:
                    return None

        return parsed, host, is_ip

    except (ValueError, TypeError, UnicodeError):
        return None


def analyze_url(url):
    """
    Analyze URL text only.

    Keeps the original Day 1 API signature:
        analyze_url(url)

    Returns six agreed output fields.
    """

    parsed_info = parse_http_url(url)

    if parsed_info is None:
        return unable_to_assess()

    parsed, host, is_ip = parsed_info

    signals = []
    reasons = []
    points = 0

    def add_signal(code, weight=1):
        nonlocal points

        if code not in signals:
            signals.append(code)

            # Explanation always comes from
            # the actual triggered signal.
            reasons.append(
                SIGNAL_EXPLANATIONS[code]
            )

            points += weight

    # Rule 1: IP address as host
    if is_ip:
        add_signal("ip_address_host", 2)

    # Rule 2: User information before @
    if "@" in parsed.netloc:
        add_signal("userinfo_present", 2)

    # Rule 3: Punycode
    if any(
        label.startswith("xn--")
        for label in host.split(".")
    ):
        add_signal("punycode_hostname")

    # Rule 4: Many subdomains
    if not is_ip and len(host.split(".")) >= 5:
        add_signal("many_subdomains")

    # Rule 5: Long hostname
    if len(host) > 60:
        add_signal("long_hostname")

    # Rule 6: Repeated hyphens
    if "--" in host and "xn--" not in host:
        add_signal("repeated_hyphens")

    # Rule 7: Words in the path or query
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
        add_signal("credential_or_urgency_words")

    # Rule 8: Multiple percent-encoded elements
    encoded_parts = re.findall(
        r"%[0-9a-fA-F]{2}",
        url,
    )

    if len(encoded_parts) >= 3:
        add_signal("multiple_encoded_characters")

    # Conservative heuristic thresholds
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

    test_url = (
        "https://user@192.0.2.10/urgent/verify"
    )

    result = analyze_url(test_url)

    print(json.dumps(result, indent=2))
