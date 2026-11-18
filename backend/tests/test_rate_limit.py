
"""Drusti AI - API rate-limit security test."""

from fastapi.testclient import TestClient

from main import app, limiter, verify_firebase_user


def fake_verified_user():
    """Simulate an authenticated user for this local test."""
    return {
        "uid": "synthetic-rate-limit-test-user",
        "email_verified": True,
    }


def test_text_endpoint_rate_limit():
    """Authenticated requests must be limited to 20/minute."""

    app.dependency_overrides[verify_firebase_user] = fake_verified_user

    limiter.reset()

    try:
        with TestClient(app) as client:
            responses = []

            for _ in range(22):
                response = client.post(
                    "/api/analyze/text",
                    json={
                        "source": "sms",
                        "text": "Synthetic test message",
                    },
                )
                responses.append(response.status_code)

        assert 429 in responses, (
            f"Expected HTTP 429, got: {responses}"
        )

    finally:
        app.dependency_overrides.pop(verify_firebase_user, None)
        limiter.reset()
