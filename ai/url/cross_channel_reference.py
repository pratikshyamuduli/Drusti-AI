
"""
Drusti AI — Cross-Channel Reference
Owner: Debashree Behera
Date: November 15, 2026

Offline reference only.
No network requests.
No persistent user-history storage.
"""

import hashlib
import hmac

from ai.url.url_detector import parse_http_url


def normalized_hostname(url):
    """
    Return the normalized hostname of a valid HTTP/HTTPS URL.

    Reuse the established URL parser to preserve
    existing validation decisions.

    Return None when the URL cannot be assessed.
    """
    parsed_info = parse_http_url(url)

    if parsed_info is None:
        return None

    parsed, host, is_ip = parsed_info

    # Avoid treating userinfo-bearing URLs as
    # acceptable identity references.
    if parsed.username is not None:
        return None

    if parsed.password is not None:
        return None

    return host


def same_hostname(first_url, second_url):
    """
    Exact normalized-host match.

    A match is not proof of a scam.
    """
    first = normalized_hostname(first_url)
    second = normalized_hostname(second_url)

    if first is None or second is None:
        return False

    return first == second


def host_fingerprint(url, secret):
    """
    Generate a keyed HMAC-SHA-256 digest.

    IMPORTANT:
    - Secret must be per-device.
    - Secret must be generated using a secure RNG.
    - Mobile implementation must protect it using
      OS-backed secure key management.
    - Do not commit real user secrets.
    """
    host = normalized_hostname(url)

    if host is None:
        return None

    if not isinstance(secret, bytes):
        raise TypeError("Secret must be bytes")

    if len(secret) < 32:
        raise ValueError(
            "A secret of at least 32 bytes is required"
        )

    digest = hmac.new(
        secret,
        host.encode("utf-8"),
        hashlib.sha256,
    )

    return digest.hexdigest()


def fingerprints_match(first_url, second_url, secret):
    """
    Compare two fingerprints using the same key.
    """
    first = host_fingerprint(first_url, secret)
    second = host_fingerprint(second_url, secret)

    if first is None or second is None:
        return False

    return hmac.compare_digest(first, second)
