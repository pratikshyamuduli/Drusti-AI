
"""
Drusti AI - November 16 Odia API Integration Tests
Owner: Srusti
"""

import pytest

from fastapi.testclient import TestClient

from main import app, verify_firebase_user


client = TestClient(app)

EXPECTED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}


@pytest.fixture
def authenticated():
    """
    Simulate a verified Firebase test user.

    This does not disable production authentication.
    """
    app.dependency_overrides[verify_firebase_user] = (
        lambda: {
            "uid": "synthetic-odia-user",
            "email_verified": True,
        }
    )

    yield

    app.dependency_overrides.pop(
        verify_firebase_user,
        None,
    )


def test_odia_otp_sms(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": "ଆପଣଙ୍କ OTP ତୁରନ୍ତ ପଠାନ୍ତୁ ।",
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert set(data) == EXPECTED_FIELDS
    assert data["risk_level"] == "high"
    assert (
        "odia_otp_disclosure_request"
        in data["signals"]
    )


def test_harmless_odia_sms(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": (
                "ଆଜି ଆମ ଶ୍ରେଣୀ ସକାଳ "
                "ଦଶଟାରେ ଆରମ୍ଭ ହେବ ।"
            ),
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert set(data) == EXPECTED_FIELDS
    assert data["risk_level"] == "unable_to_assess"
    assert data["signals"] == []


def test_odia_email(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "email",
            "subject": "OTP ସୂଚନା",
            "text": "ଆପଣଙ୍କ OTP ତୁରନ୍ତ ପଠାନ୍ତୁ ।",
            "sender": "demo@example.org",
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert set(data) == EXPECTED_FIELDS
    assert (
        "odia_otp_disclosure_request"
        in data["signals"]
    )


def test_english_otp_still_works(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": "Please share your OTP now",
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert set(data) == EXPECTED_FIELDS
    assert data["risk_level"] == "high"
    assert "otp_request" in data["signals"]


def test_odia_requires_authentication():
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": "ଆପଣଙ୍କ OTP ତୁରନ୍ତ ପଠାନ୍ତୁ ।",
        },
    )

    assert response.status_code == 401


def test_odia_with_embedded_url(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": (
                "ଆପଣଙ୍କ OTP ତୁରନ୍ତ ପଠାନ୍ତୁ । "
                "https://example.org/info"
            ),
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert set(data) == EXPECTED_FIELDS
    assert data["risk_level"] == "high"
