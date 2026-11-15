
"""
Drusti AI — Lookalike Domain Reference
Owner: Debashree Behera
Date: November 15, 2026

Synthetic examples only.
No live website requests.
No claim of verified impersonation.
"""

from ai.url.cross_channel_reference import (
    normalized_hostname,
)


def is_same_or_subdomain(host, official_host):
    """
    Match only an exact host or true subdomain.
    """
    return (
        host == official_host
        or host.endswith("." + official_host)
    )


def compare_with_curated_domain(url, official_host):
    """
    Compare URL host with an approved reference host.

    This is a limited reference function.
    A mismatch alone does not prove fraud.
    """
    host = normalized_hostname(url)

    if host is None:
        return {
            "status": "unable_to_assess",
            "signal": None,
            "reason": "URL could not be assessed.",
        }

    official = normalized_hostname(
        "https://" + official_host
    )

    if official is None:
        return {
            "status": "unable_to_assess",
            "signal": None,
            "reason": "Reference domain is invalid.",
        }

    if is_same_or_subdomain(host, official):
        return {
            "status": "reference_host_match",
            "signal": None,
            "reason": (
                "The URL hostname is within the "
                "supplied reference domain."
            ),
        }

    # Detect an illustrative subdomain trap.
    if (
        host.startswith(official + ".")
        or ("." + official + ".") in host
    ):
        return {
            "status": "review",
            "signal": "misleading_domain_placement",
            "reason": (
                "The reference domain text appears "
                "inside a different destination hostname."
            ),
        }

    return {
        "status": "not_matched",
        "signal": None,
        "reason": (
            "The URL hostname does not match the "
            "supplied reference domain. This alone "
            "does not establish impersonation."
        ),
    }
