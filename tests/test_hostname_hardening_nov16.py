
"""
Drusti AI — Nov 16 hostname hardening tests.

Owner: Debashree Behera
Synthetic test cases only.
No network requests.
"""

import hashlib
import hmac

import pytest

from ai.url.cross_channel_reference import (
    normalized_hostname,
    same_hostname,
    host_fingerprint,
    fingerprints_match,
)


@pytest.mark.parametrize(
    "url,expected_host",
    [
        ("https://EXAMPLE.COM/login", "example.com"),
        ("https://example.com:443/a", "example.com"),
        ("http://example.com:8080/a", "example.com"),
        ("https://example.com./", "example.com"),
        ("https://bücher.example", "xn--bcher-kva.example"),
        ("https://xn--bcher-kva.example", "xn--bcher-kva.example"),
        ("https://login.example.com", "login.example.com"),
        ("https://bank.example.co.uk", "bank.example.co.uk"),
        ("https://example.co.uk", "example.co.uk"),
        ("http://192.0.2.10/a", "192.0.2.10"),
    ],
)
def test_normalized_hostnames(url, expected_host):
    assert normalized_hostname(url) == expected_host


@pytest.mark.parametrize(
    "first,second,expected",
    [
        (
            "https://EXAMPLE.COM/a",
            "https://example.com/b",
            True,
        ),
        (
            "https://example.com:443/a",
            "https://example.com/b",
            True,
        ),
        (
            "https://example.com./a",
            "https://example.com/b",
            True,
        ),
        (
            "https://bücher.example/a",
            "https://xn--bcher-kva.example/b",
            True,
        ),
        (
            "https://login.example.com",
            "https://example.com",
            False,
        ),
        (
            "https://bank.example.co.uk",
            "https://example.co.uk",
            False,
        ),
        (
            "https://bank.example.attacker.example",
            "https://bank.example",
            False,
        ),
        (
            "https://example.com",
            "https://unrelated.example",
            False,
        ),
    ],
)
def test_exact_host_comparison(first, second, expected):
    assert same_hostname(first, second) is expected


@pytest.mark.parametrize(
    "url",
    [
        "",
        "https://",
        "ftp://example.com",
        "https://example.com:99999",
        "https://example.com:abc",
        "https://example.com/has space",
        "https://user@example.com/path",
        "https://example.com\\@other.example",
        "https://localhost",
        "https://example..com",
        "https://example.com" + "a" * 2100,
    ],
)
def test_invalid_matching_inputs(url):
    assert normalized_hostname(url) is None


def test_hmac_matches_standard_reference():
    secret = bytes(range(32))
    url = "https://EXAMPLE.COM./verify"

    actual = host_fingerprint(url, secret)

    expected = hmac.new(
        secret,
        b"example.com",
        hashlib.sha256,
    ).hexdigest()

    assert actual == expected
    assert len(actual) == 64


def test_hmac_is_deterministic():
    secret = bytes(range(32))
    url = "https://example.com"

    assert host_fingerprint(
        url, secret
    ) == host_fingerprint(url, secret)


def test_hmac_ignores_path_for_same_host():
    secret = bytes(range(32))

    assert fingerprints_match(
        "https://example.com/first",
        "https://example.com/second",
        secret,
    )


def test_different_hosts_do_not_match():
    secret = bytes(range(32))

    assert not fingerprints_match(
        "https://example.com",
        "https://other.example",
        secret,
    )


def test_different_keys_do_not_produce_same_digest():
    url = "https://example.com"
    key_a = bytes(range(32))
    key_b = bytes(range(1, 33))

    assert host_fingerprint(
        url, key_a
    ) != host_fingerprint(url, key_b)


def test_short_key_is_rejected():
    with pytest.raises(ValueError):
        host_fingerprint(
            "https://example.com",
            b"short",
        )



def test_multiple_trailing_dots_are_rejected():
    assert normalized_hostname(
        "https://example.com.."
    ) is None
