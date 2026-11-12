
import pytest

from ai.url.url_detector import analyze_url


# --------------------------------------------------
# 10 BENIGN SYNTHETIC URLS
# Expected result: LOW
# --------------------------------------------------

BENIGN_URLS = [
    "https://www.example.com",
    "https://www.example.com/about",
    "https://shop.example.com/products",
    "https://school.example.org/classes",
    "https://library.example.org/catalog",
    "https://college.example.edu/events",
    "https://news.example.com/article",
    "https://support.example.com/contact",
    "https://docs.example.org/guide",
    "https://portal.example.com/dashboard",
]


# --------------------------------------------------
# 10 SUSPICIOUS-LOOKING SYNTHETIC URLS
# Expected result: MEDIUM or HIGH
# --------------------------------------------------

SUSPICIOUS_URLS = [
    "https://user@192.0.2.10/urgent/verify",
    "https://192.0.2.20/login",
    "https://user@bank.example/login",
    "https://xn--pay-6ma.example/login",
    "https://a.b.c.d.example.com/",
    "https://account--security.example/login",
    "https://bank.example/urgent/verify",
    "https://bank.example/otp",
    "https://bank.example/%61%62%63/login",
    "https://login---update.example/kyc",
]


# --------------------------------------------------
# TEST 1: BENIGN URLS
# --------------------------------------------------

@pytest.mark.parametrize("url", BENIGN_URLS)
def test_benign_urls(url):

    result = analyze_url(url)

    assert result["risk_level"] == "low"
    assert result["signals"] == []
    assert result["reasons"] == []


# --------------------------------------------------
# TEST 2: SUSPICIOUS URL PATTERNS
# --------------------------------------------------

@pytest.mark.parametrize("url", SUSPICIOUS_URLS)
def test_suspicious_patterns(url):

    result = analyze_url(url)

    assert result["risk_level"] in ("medium", "high")

    assert len(result["signals"]) >= 1

    assert len(result["signals"]) == len(result["reasons"])


# --------------------------------------------------
# TEST 3: UNSUPPORTED URL SCHEME
# --------------------------------------------------

def test_non_http_scheme():

    result = analyze_url(
        "mailto:user@example.com"
    )

    assert result["risk_level"] == "unable_to_assess"


# --------------------------------------------------
# TEST 4: EMPTY INPUT
# --------------------------------------------------

def test_empty_input():

    result = analyze_url("")

    assert result["risk_level"] == "unable_to_assess"


# --------------------------------------------------
# TEST 5: EXCESSIVELY LONG INPUT
# --------------------------------------------------

def test_excessively_long_input():

    result = analyze_url(
        "https://example.com/" + "a" * 3000
    )

    assert result["risk_level"] == "unable_to_assess"


# --------------------------------------------------
# TEST 6: NO FABRICATED DOMAIN VERIFICATION
# --------------------------------------------------

def test_no_fabricated_official_domain_claim():

    result = analyze_url(
        "https://user@192.0.2.10/urgent/verify"
    )

    assert (
        "lookalike_authority"
        not in result["signals"]
    )

    for reason in result["reasons"]:

        assert (
            "verified domain list"
            not in reason.lower()
        )
