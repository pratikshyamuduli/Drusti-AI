
"""
Drusti AI - SMS/Email Link Analysis
Owner: Debashree Behera
Date: November 12, 2026

Combines URL extraction, existing URL analysis,
and an optional sender-domain mismatch indicator.

No network requests are performed.
"""

import re
from email.utils import parseaddr

from ai.url.link_extractor import extract_urls
from ai.url.url_detector import analyze_url, parse_http_url


SENDER_MISMATCH_SIGNAL = "sender_domain_mismatch"

SENDER_MISMATCH_REASON = (
    "The linked destination hostname is not the same as, "
    "or a subdomain of, the pasted sender domain. "
    "This is an unverified clue, not proof of email spoofing."
)

SENDER_LIMITATION = (
    "The sender address was pasted by the user and has not "
    "been authenticated. Legitimate messages may contain "
    "third-party links."
)


def sender_domain_from_address(sender):
    """
    Extract a syntactically valid sender email domain.

    Example:
        alerts@bank.example -> bank.example

    Returns None if the address is missing or invalid.
    """

    if not isinstance(sender, str):
        return None

    if not sender or len(sender) > 320:
        return None

    _, address = parseaddr(sender)

    if address.count("@") != 1:
        return None

    local_part, domain = address.rsplit("@", 1)

    if not local_part or not domain:
        return None

    if re.search(r"\s", local_part):
        return None

    if any(char in local_part for char in "<>():;,\\"):
        return None

    try:
        domain = (
            domain.encode("idna")
            .decode("ascii")
            .lower()
            .rstrip(".")
        )
    except UnicodeError:
        return None

    if len(domain) > 253:
        return None

    labels = domain.split(".")

    if len(labels) < 2:
        return None

    for label in labels:
        if not re.fullmatch(
            r"[a-z0-9](?:[a-z0-9-]*[a-z0-9])?",
            label,
        ):
            return None

    return domain


def hostname_matches_sender(link_host, sender_domain):
    """
    Compare a link hostname with the claimed sender domain.

    A hostname matches if:
    1. Both hostnames are identical.
    2. The link hostname is a subdomain of the sender domain.

    This is a limited comparison, not a complete
    organizational-domain or public-suffix comparison.
    """

    if not link_host or not sender_domain:
        return False

    if link_host == sender_domain:
        return True

    if link_host.endswith("." + sender_domain):
        return True

    return False


def analyze_link_with_sender(url, sender=""):
    """
    Analyze one URL and optionally compare its hostname
    with the domain of a pasted sender email address.

    Returns the existing six-field URL analysis structure.
    """

    result = analyze_url(url)

    # Do not compare sender information when the URL
    # could not be assessed.
    if result["risk_level"] == "unable_to_assess":
        return result

    sender_domain = sender_domain_from_address(sender)

    # No usable sender address: return normal URL analysis.
    if sender_domain is None:
        return result

    parsed_info = parse_http_url(url)

    if parsed_info is None:
        return result

    _, link_host, _ = parsed_info

    if not hostname_matches_sender(link_host, sender_domain):

        if SENDER_MISMATCH_SIGNAL not in result["signals"]:
            result["signals"].append(
                SENDER_MISMATCH_SIGNAL
            )

            result["reasons"].append(
                SENDER_MISMATCH_REASON
            )

        # A mismatch alone should not create a High rating.
        if result["risk_level"] == "low":
            result["risk_level"] = "medium"

    result["limitations"] += " " + SENDER_LIMITATION

    return result


def analyze_message_links(text, sender=""):
    """
    Extract and analyze all URLs in supplied SMS/email text.

    Returns a list of records containing:
        url
        analysis

    These are internal integration records,
    not public API response objects.
    """

    urls = extract_urls(text)

    results = []

    for url in urls:
        analysis = analyze_link_with_sender(
            url,
            sender=sender,
        )

        results.append({
            "url": url,
            "analysis": analysis,
        })

    return results


if __name__ == "__main__":
    import json

    sample_text = (
        "Please verify your account at "
        "https://verify.other.example/login."
    )

    sample_sender = "alerts@bank.example"

    result = analyze_message_links(
        sample_text,
        sender=sample_sender,
    )

    print(json.dumps(result, indent=2))
