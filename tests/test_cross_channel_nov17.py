
"""
Drusti AI - November 17 cross-channel reference tests.

Owner: Debashree Behera
Branch: ai-de

Offline reference tests only.
These do not verify Android local storage or consent UI.
"""

import pytest

from ai.url.cross_channel_reference import (
    normalized_hostname,
    same_hostname,
    host_fingerprint,
    fingerprints_match,
)

# Public, synthetic key for reproducible tests only.
# Never use this as a real device's production secret.
TEST_SECRET = bytes(range(32))


@pytest.mark.parametrize(
    "first,second",
    [
        (
            "https://BANK.EXAMPLE/verify",
            "https://bank.example/help",
        ),
        (
            "https://bank.example./login",
            "https://bank.example/account",
        ),
        (
            "https://bücher.example/help",
            "https://xn--bcher-kva.example/login",
        ),
    ],
)
def test_same_host_across_url_sources(first, second):
    assert same_hostname(first, second)


@pytest.mark.parametrize(
    "first,second",
    [
        (
            "https://bank.example",
            "https://other.example",
        ),
        (
            "https://login.bank.example",
            "https://bank.example",
        ),
        (
            "https://bank.example",
            "https://bank.example.attacker.example",
        ),
    ],
)
def test_different_hosts_never_match(first, second):
    assert not same_hostname(first, second)


def test_keyed_fingerprint_same_host():
    sms = "https://BANK.EXAMPLE/verify"
    qr = "https://bank.example/account"

    assert fingerprints_match(
        sms,
        qr,
        TEST_SECRET,
    )


def test_fingerprint_different_host():
    sms = "https://bank.example"
    manual = "https://other.example"

    assert not fingerprints_match(
        sms,
        manual,
        TEST_SECRET,
    )


def test_different_keys_produce_different_digests():
    url = "https://bank.example"

    key_a = bytes(range(32))
    key_b = bytes(range(1, 33))

    assert host_fingerprint(
        url, key_a
    ) != host_fingerprint(url, key_b)


def test_invalid_url_cannot_match():
    assert normalized_hostname("not-a-url") is None
    assert not same_hostname(
        "not-a-url",
        "https://bank.example",
    )


def test_non_http_url_cannot_match():
    assert normalized_hostname(
        "upi://pay?pa=demo@example"
    ) is None
