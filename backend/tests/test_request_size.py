
"""Drusti AI - Request-size security tests."""

from fastapi.testclient import TestClient

from main import app, MAX_BODY_BYTES, verify_firebase_user

client = TestClient(app)


def test_normal_request_body_allowed():
    """A valid, small URL request should reach the API successfully."""

    def fake_verified_user():
        return {
            "uid": "synthetic-request-size-test-user",
            "email_verified": True,
        }

    app.dependency_overrides[verify_firebase_user] = fake_verified_user

    try:
        response = client.post(
            "/api/analyze/url",
            json={
                "source": "manual",
                "url": "https://example.com",
            },
        )

        assert response.status_code == 200, response.text

    finally:
        app.dependency_overrides.pop(verify_firebase_user, None)
        
def test_oversized_request_rejected():
    response = client.post(
        "/api/analyze/url",
        content=b"x" * (MAX_BODY_BYTES + 1),
        headers={"content-type": "application/json"},
    )

    assert response.status_code == 413


def test_invalid_content_length_rejected():
    response = client.post(
        "/api/analyze/url",
        content=b"{}",
        headers={
            "content-type": "application/json",
            "content-length": "invalid",
        },
    )

    assert response.status_code == 400
