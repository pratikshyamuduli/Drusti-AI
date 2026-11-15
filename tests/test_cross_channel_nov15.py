
"""
Nov 15 cross-channel reference tests.
Synthetic inputs only.
"""

import secrets

from ai.url.cross_channel_reference import (
    normalized_hostname,
    same_hostname,
    host_fingerprint,
    fingerprints_match,
)


def test_hostname_lowercase():
    assert normalized_hostname(
        "https://EXAMPLE.COM/login"
    ) == "example.com"


def test_hostname_trailing_dot():
    assert normalized_hostname(
        "https://example.com./verify"
    ) == "example.com"


def test_port_does_not_change_hostname():
    assert same_hostname(
        "https://example.com:443/help",
        "https://example.com/login",
    )


def test_same_host_different_paths():
    assert same_hostname(
        "https://example.com/verify",
        "https://EXAMPLE.COM/help",
    )


def test_different_hosts():
    assert not same_hostname(
        "https://example.com/help",
        "https://other.example/help",
    )


def test_subdomain_is_not_same_host():
    assert not same_hostname(
        "https://login.example.com",
        "https://example.com",
    )


def test_invalid_url():
    assert normalized_hostname(
        "ftp://example.com"
    ) is None


def test_malformed_url():
    assert normalized_hostname(
        "https://"
    ) is None


def test_same_host_same_fingerprint():
    secret = secrets.token_bytes(32)

    assert fingerprints_match(
        "https://EXAMPLE.COM/verify",
        "https://example.com/help",
        secret,
    )


def test_different_host_different_fingerprint():
    secret = secrets.token_bytes(32)

    assert not fingerprints_match(
        "https://example.com",
        "https://other.example",
        secret,
    )


def test_different_keys_produce_different_digests():
    first_key = secrets.token_bytes(32)
    second_key = secrets.token_bytes(32)

    assert host_fingerprint(
        "https://example.com",
        first_key,
    ) != host_fingerprint(
        "https://example.com",
        second_key,
    )


def test_missing_key_rejected():
    try:
        host_fingerprint(
            "https://example.com",
            b"short-key",
        )
    except ValueError:
        return

    assert False, "Short secret was not rejected"


def test_unicode_hostname():
    assert normalized_hostname(
        "https://bücher.example"
    ) == "xn--bcher-kva.example"


def test_ip_hostname():
    assert normalized_hostname(
        "http://192.0.2.10/help"
    ) == "192.0.2.10"


def test_userinfo_reference_rejected():
    assert normalized_hostname(
        "https://user@example.com/login"
    ) is None
