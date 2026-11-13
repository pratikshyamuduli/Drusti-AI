
import pytest

from fastapi.testclient import TestClient

from main import app, verify_firebase_user


client = TestClient(app)


@pytest.fixture
def authenticated():
    """
    Simulate a verified Firebase user for testing.

    This does NOT disable authentication in production.
    """
    app.dependency_overrides[verify_firebase_user] = (
        lambda: {
            "uid": "synthetic-test-user",
            "email_verified": True,
        }
    )

    yield

    app.dependency_overrides.pop(
        verify_firebase_user, None
    )


def test_authentication_is_required():
    response = client.post(
        "/api/analyze/url",
        json={
            "source": "manual",
            "url": "https://example.org/info",
        },
    )

    assert response.status_code == 401


def test_url_detector_finds_structural_signals(
    authenticated,
):
    response = client.post(
        "/api/analyze/url",
        json={
            "source": "manual",
            "url": (
                "https://user@127.0.0.1/"
                "urgent/verify?otp=123"
            ),
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert data["risk_level"] == "high"
    assert "ip_address_host" in data["signals"]
    assert "userinfo_present" in data["signals"]


def test_ordinary_url_has_expected_structure(
    authenticated,
):
    response = client.post(
        "/api/analyze/url",
        json={
            "source": "manual",
            "url": "https://example.org/info",
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert data["risk_level"] == "low"
    assert data["signals"] == []
    assert data["limitations"]


def test_sms_response_matches_contract(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": "Your appointment is tomorrow.",
            "subject": "",
            "sender": "",
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert set(data.keys()) == {
        "risk_level",
        "scam_type",
        "signals",
        "reasons",
        "safe_actions",
        "limitations",
    }

    assert data["risk_level"] in {
        "low",
        "medium",
        "high",
        "unable_to_assess",
    }


def test_email_not_falsely_marked_safe(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "email",
            "text": "Please check this message.",
            "subject": "Account update",
            "sender": "test@example.org",
        },
    )

    assert response.status_code == 200

    data = response.json()

    assert data["risk_level"] == "unable_to_assess"


def test_verification_directory_contract(authenticated):
    response = client.get("/api/verification")

    assert response.status_code == 200

    data = response.json()

    assert "services" in data
    assert "limitations" in data


def test_invalid_text_source_rejected(authenticated):
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "unsupported_source",
            "text": "Test message",
        },
    )

    assert response.status_code == 422


def test_large_request_rejected():
    response = client.post(
        "/api/analyze/text",
        json={
            "source": "sms",
            "text": "A" * 12001,
        },
    )

    assert response.status_code == 413
