
import os
from typing import Literal

import firebase_admin
from firebase_admin import auth
from fastapi import Depends, FastAPI, HTTPException, Request
from fastapi.responses import JSONResponse
from fastapi.security import (
    HTTPAuthorizationCredentials,
    HTTPBearer,
)
from pydantic import BaseModel, Field
from slowapi import Limiter
from slowapi.errors import RateLimitExceeded
from slowapi.util import get_remote_address


# --------------------------------------
# 1. App configuration
# --------------------------------------

app = FastAPI(
    title="Drusti AI Backend",
    description="Fraud-warning API - Day 1 skeleton",
    version="0.1.0",
)

MAX_BODY_BYTES = 12000

limiter = Limiter(key_func=get_remote_address)
app.state.limiter = limiter

bearer = HTTPBearer(auto_error=False)


# --------------------------------------
# 2. Rate-limit error handler
# --------------------------------------

@app.exception_handler(RateLimitExceeded)
async def rate_limit_error(request, exc):
    return JSONResponse(
        status_code=429,
        content={
            "detail": "Too many requests. Try again later."
        },
    )


# --------------------------------------
# 3. Request size protection
# --------------------------------------

@app.middleware("http")
async def check_request_size(request: Request, call_next):
    length = request.headers.get("content-length")

    if length is not None:
        try:
            size = int(length)
        except ValueError:
            return JSONResponse(
                status_code=400,
                content={"detail": "Invalid Content-Length"},
            )

        if size > MAX_BODY_BYTES:
            return JSONResponse(
                status_code=413,
                content={"detail": "Request body too large"},
            )

    return await call_next(request)


# --------------------------------------
# 4. Input models
# --------------------------------------

class TextRequest(BaseModel):
    source: Literal["sms", "email"]
    text: str = Field(min_length=1, max_length=5000)
    subject: str = Field(default="", max_length=300)
    sender: str = Field(default="", max_length=320)


class URLRequest(BaseModel):
    source: Literal["manual", "sms", "qr", "email"]
    url: str = Field(min_length=1, max_length=2048)


# --------------------------------------
# 5. Output models
# --------------------------------------

class AnalysisResponse(BaseModel):
    risk_level: Literal[
        "low",
        "medium",
        "high",
        "unable_to_assess",
    ]
    scam_type: str
    signals: list[str]
    reasons: list[str]
    safe_actions: list[str]
    limitations: str


class VerificationEntry(BaseModel):
    name: str
    official_url: str
    purpose: str
    checked_on: str


class VerificationResponse(BaseModel):
    services: list[VerificationEntry]
    limitations: str


# --------------------------------------
# 6. Firebase authentication
# --------------------------------------

def verify_firebase_user(
    credentials: HTTPAuthorizationCredentials | None = Depends(bearer),
):
    if credentials is None:
        raise HTTPException(
            status_code=401,
            detail="Firebase ID token required",
            headers={"WWW-Authenticate": "Bearer"},
        )

    # Credentials are configured separately
    # and are never placed in source code.
    try:
        firebase_admin.get_app()
    except ValueError:
        try:
            firebase_admin.initialize_app(
                options={
                    "projectId": os.environ.get(
                        "FIREBASE_PROJECT_ID"
                    )
                }
            )
        except Exception:
            raise HTTPException(
                status_code=503,
                detail="Authentication service unavailable",
            )

    try:
        decoded = auth.verify_id_token(
            credentials.credentials,
            check_revoked=True,
        )
    except (
        auth.InvalidIdTokenError,
        auth.ExpiredIdTokenError,
        auth.RevokedIdTokenError,
        auth.UserDisabledError,
        ValueError,
    ):
        raise HTTPException(
            status_code=401,
            detail="Invalid or expired Firebase token",
            headers={"WWW-Authenticate": "Bearer"},
        )
    except Exception:
        raise HTTPException(
            status_code=503,
            detail="Authentication service unavailable",
        )

    if not decoded.get("email_verified", False):
        raise HTTPException(
            status_code=403,
            detail="Email verification required",
        )

    return decoded


# --------------------------------------
# 7. Public health check
# --------------------------------------

@app.get("/health")
def health():
    return {"status": "ok"}


# --------------------------------------
# 8. Text analysis placeholder
# --------------------------------------

@app.post(
    "/api/analyze/text",
    response_model=AnalysisResponse,
)
@limiter.limit("20/minute")
def analyze_text(
    request: Request,
    payload: TextRequest,
    user: dict = Depends(verify_firebase_user),
):
    # Shakti's real model is integrated later.
    # Never fabricate risk signals.
    return AnalysisResponse(
        risk_level="unable_to_assess",
        scam_type="unknown",
        signals=[],
        reasons=[],
        safe_actions=[
            "Do not share OTPs or passwords.",
            "Verify important claims independently.",
        ],
        limitations=(
            "Demo placeholder only. "
            "Text detector is not integrated yet."
        ),
    )


# --------------------------------------
# 9. URL analysis placeholder
# --------------------------------------

@app.post(
    "/api/analyze/url",
    response_model=AnalysisResponse,
)
@limiter.limit("20/minute")
def analyze_url(
    request: Request,
    payload: URLRequest,
    user: dict = Depends(verify_firebase_user),
):
    # Debashree's real detector is integrated later.
    # This endpoint never opens or fetches the URL.
    return AnalysisResponse(
        risk_level="unable_to_assess",
        scam_type="unknown",
        signals=[],
        reasons=[],
        safe_actions=[
            "Do not enter passwords into unknown websites.",
            "Use an independently verified official site.",
        ],
        limitations=(
            "Demo placeholder only. "
            "URL detector is not integrated yet."
        ),
    )


# --------------------------------------
# 10. Official verification directory
# --------------------------------------

@app.get(
    "/api/verification",
    response_model=VerificationResponse,
)
@limiter.limit("20/minute")
def get_verification(
    request: Request,
    user: dict = Depends(verify_firebase_user),
):
    # Official directory entries will be
    # researched, checked and added on Day 3.
    return VerificationResponse(
        services=[],
        limitations=(
            "Official directory curation is pending."
        ),
    )
