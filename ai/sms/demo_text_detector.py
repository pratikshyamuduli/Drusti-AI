
"""
Drusti AI — Day 2 Text Detector Demo

Synthetic examples only.
No private messages or real credentials.
"""

import json

from ai.sms.text_detector import analyze_text


examples = [
    {
        "name": "Ordinary appointment SMS",
        "text": "Your appointment is at 10 AM tomorrow.",
        "source": "sms",
        "subject": "",
    },
    {
        "name": "Fake OTP request",
        "text": "Please share your OTP immediately.",
        "source": "sms",
        "subject": "",
    },
    {
        "name": "Fake KYC warning",
        "text": "KYC incomplete. Your account will be blocked.",
        "source": "sms",
        "subject": "",
    },
    {
        "name": "Digital arrest impersonation",
        "text": "You are under digital arrest. Contact us.",
        "source": "sms",
        "subject": "",
    },
    {
        "name": "Electricity disconnection threat",
        "text": "Electricity will be disconnected tonight.",
        "source": "sms",
        "subject": "",
    },
    {
        "name": "Email subject warning",
        "text": "Contact our office immediately.",
        "source": "email",
        "subject": "You are under digital arrest",
    },
    {
        "name": "Odia message",
        "text": "ଆପଣଙ୍କ ଖାତା ଯାଞ୍ଚ କରନ୍ତୁ",
        "source": "sms",
        "subject": "",
    },
]


for example in examples:
    print("\n" + "=" * 60)
    print("SCENARIO:", example["name"])

    result = analyze_text(
        text=example["text"],
        source=example["source"],
        subject=example["subject"],
    )

    print(
        json.dumps(
            result,
            ensure_ascii=False,
            indent=2,
        )
    )
