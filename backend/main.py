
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

from detector_adapter import (
    analyze_text_payload,
    analyze_url_payload,
)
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
    """Reject requests larger than the configured byte limit."""

    length = request.headers.get("content-length")

    if length is not None:
        try:
            size = int(length)
        except ValueError:
            return JSONResponse(
                status_code=400,
                content={"detail": "Invalid Content-Length"},
            )

        if size < 0:
            return JSONResponse(
                status_code=400,
                content={"detail": "Invalid Content-Length"},
            )

        if size > MAX_BODY_BYTES:
            return JSONResponse(
                status_code=413,
                content={"detail": "Request body too large"},
            )

    body = await request.body()

    if len(body) > MAX_BODY_BYTES:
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
    result = analyze_text_payload(
    text=payload.text,
    source=payload.source,
    subject=payload.subject,
    sender=payload.sender,
)
    
    return AnalysisResponse(**result)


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
    result = analyze_url_payload(payload.url)

    return AnalysisResponse(**result)



# --------------------------------------
# 10. Official verification directory
# --------------------------------------

OFFICIAL_SERVICES = [
    {
        "name": "National Cyber Crime Reporting Portal",
        "official_url": "https://cybercrime.gov.in/",
        "purpose": (
            "Government of India portal for reporting "
            "cybercrime, including online financial fraud. "
            "For urgent financial cyber fraud assistance, "
            "call 1930."
        ),
        "checked_on": "2026-11-13",
    },
    {
        "name": "Reserve Bank of India - Complaint Management System",
        "official_url": "https://cms.rbi.org.in/",
        "purpose": (
            "Submit or track eligible complaints concerning "
            "RBI-regulated financial institutions under "
            "the applicable RBI grievance process."
        ),
        "checked_on": "2026-11-13",
    },
]


@app.get(
    "/api/verification",
    response_model=VerificationResponse,
)
@limiter.limit("20/minute")
def get_verification(
    request: Request,
    user: dict = Depends(verify_firebase_user),
):
    return VerificationResponse(
        services=[
            VerificationEntry(**service)
            for service in OFFICIAL_SERVICES
        ],
        limitations=(
            "This is a small manually curated directory. "
            "It does not verify the ownership of URLs "
            "submitted for scam analysis. "
            "Services and reporting procedures may change. "
            "Always confirm current instructions on the "
            "official website."
        ),
    )
