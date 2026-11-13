
"""
Drusti AI - Day 3 Backend Regression Tests
Owner: Srusti
Date: November 13, 2026

Tests:
- URL extraction
- Sender-domain comparison
- Combined text/link risk
- Six-field API compatibility
- Authentication
- Official verification directory
"""

import pytest

from fastapi.testclient import TestClient

from main import app, verify_firebase_user
from detector_adapter import (
    analyze_text_payload,
    analyze_url_payload,
    stronger_risk,
)


client = TestClient(app)


@pytest.fixture
def authenticated():
    """
    Simulate a verified user in tests.

    This does not change production authentication.
    """

    app.dependency_overrides[verify_firebase_user] = (
        lambda: {
            "uid": "synthetic-day3-test-user",
            "email_verified": True,
        }
    )

    yield

    app.dependency_overrides.pop(
        verify_firebase_user,
        None,
    )


EXPECTED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


def test_health_still_works():
    response = client.get("/health")

    assert response.status_code == 200
    assert response.json() == {"status": "ok"}


def test_protected_endpoint_requires_token():
    response = client.post(
        "/api/analyze/url",
        json={
            "source": "manual",
            "url": "https://example.com",
        },
    )

    assert response.status_code == 401


def test_email_sender_mismatch_detected():
    result = analyze_text_payload(
        text="Please read https://other.example/login",
        source="email",
        sender="alerts@bank.example",
    )

    assert "sender_domain_mismatch" in result["signals"]
    assert result["risk_level"] in ("medium", "high")


def test_matching_email_sender_no_mismatch():
    result = analyze_text_payload(
        text="Read https://bank.example/about",
        source="email",
        sender="alerts@bank.example",
    )

    assert "sender_domain_mismatch" not in result["signals"]


def test_sms_does_not_use_email_sender_comparison():
    result = analyze_text_payload(
        text="Read https://other.example/about",
        source="sms",
        sender="alerts@bank.example",
    )

    assert "sender_domain_mismatch" not in result["signals"]


def test_multiple_links_are_analyzed():
    result = analyze_text_payload(
        text=(
            "Read https://example.com/info "
            "and https://user@192.0.2.10/urgent/verify"
        ),
        source="sms",
    )

    assert "ip_address_host" in result["signals"]
    assert "userinfo_present" in result["signals"]
    assert result["risk_level"] == "high"


def test_strong_risk_is_not_downgraded():
    assert stronger_risk("high", "medium") == "high"


def test_unassessable_result_not_called_safe():
    assert (
        stronger_risk(
            "unable_to_assess",
            "unable_to_assess",
        )
        == "unable_to_assess"
    )


def test_url_response_keeps_six_fields():
    result = analyze_url_payload(
        "https://example.com/about"
    )

    assert set(result.keys()) == EXPECTED_FIELDS


def test_email_endpoint_sender_integration(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "email",
            "text": "Open https://other.example/login",
            "subject": "Account notification",
            "sender": "alerts@bank.example",
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert set(data.keys()) == EXPECTED_FIELDS
    assert "sender_domain_mismatch" in data["signals"]


def test_sms_endpoint_preserves_contract(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": "Please share your OTP now",
            "subject": "",
            "sender": "",
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert set(data.keys()) == EXPECTED_FIELDS
    assert data["risk_level"] == "high"
    assert "otp_request" in data["signals"]


def test_verification_requires_authentication():
    response = client.get("/api/verification")

    assert response.status_code == 401


def test_verification_directory_has_official_entries(
    authenticated,
):
    response = client.get("/api/verification")

    assert response.status_code == 200

    data = response.json()

    assert "services" in data
    assert "limitations" in data
    assert len(data["services"]) == 2

    for service in data["services"]:
        assert set(service.keys()) == {
            "name",
            "official_url",
            "purpose",
            "checked_on",
        }

        assert service["official_url"].startswith("https://")

    urls = [
        item["official_url"]
        for item in data["services"]
    ]

    assert "https://cybercrime.gov.in/" in urls
    assert "https://cms.rbi.org.in/" in urls


def test_invalid_url_does_not_become_safe():
    result = analyze_url_payload(
        "javascript:alert(1)"
    )

    assert result["risk_level"] == "unable_to_assess"


def test_invalid_text_source_returns_422(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "social_media",
            "text": "A test message",
        },
    )

    assert response.status_code == 422


def test_large_message_rejected(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": "A" * 12001,
        },
    )

    assert response.status_code == 413
