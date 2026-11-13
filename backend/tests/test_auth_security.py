
import pytest

import firebase_admin
from firebase_admin import auth

from fastapi import HTTPException

from fastapi.security import HTTPAuthorizationCredentials

from main import verify_firebase_user


def fake_credentials():
    return HTTPAuthorizationCredentials(
        scheme="Bearer",
        credentials="synthetic-test-token",
    )


def test_missing_token_returns_401():
    with pytest.raises(HTTPException) as error:
        verify_firebase_user(credentials=None)

    assert error.value.status_code == 401


def test_verified_user_is_accepted(monkeypatch):
    """
    Simulates successful Firebase verification.
    No actual Firebase request is made.
    """

    monkeypatch.setattr(
        firebase_admin,
        "get_app",
        lambda: object(),
    )

    def fake_verify(token, check_revoked=False):
        assert token == "synthetic-test-token"
        assert check_revoked is True

        return {
            "uid": "synthetic-user",
            "email_verified": True,
        }

    monkeypatch.setattr(
        auth,
        "verify_id_token",
        fake_verify,
    )

    result = verify_firebase_user(
        credentials=fake_credentials()
    )

    assert result["email_verified"] is True


def test_unverified_email_returns_403(monkeypatch):
    monkeypatch.setattr(
        firebase_admin,
        "get_app",
        lambda: object(),
    )

    monkeypatch.setattr(
        auth,
        "verify_id_token",
        lambda token, check_revoked=False: {
            "uid": "synthetic-user",
            "email_verified": False,
        },
    )

    with pytest.raises(HTTPException) as error:
        verify_firebase_user(
            credentials=fake_credentials()
        )

    assert error.value.status_code == 403
