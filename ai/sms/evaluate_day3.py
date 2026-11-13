
"""
Drusti AI — Day 3 Synthetic Case Review
Developer: Shakti
Date: November 13, 2026

Run:
python -m ai.sms.evaluate_day3

Purpose:
- Explore realistic SMS/email scenarios.
- Identify possible false positives and missed warnings.
- Check the detector's behavior before integration.

This is a qualitative smoke review, NOT a validated
accuracy benchmark or independent fraud dataset.
"""

from ai.sms.text_detector import analyze_text


CASES = [
    {
        "name": "OTP disclosure request",
        "source": "sms",
        "text": "Please share your OTP immediately.",
        "subject": "",
        "expected": "high",
    },
    {
        "name": "KYC account threat",
        "source": "sms",
        "text": "KYC incomplete. Your account will be blocked.",
        "subject": "",
        "expected": "high",
    },
    {
        "name": "Digital arrest impersonation",
        "source": "sms",
        "text": "You are under digital arrest.",
        "subject": "",
        "expected": "high",
    },
    {
        "name": "Electricity disconnection threat",
        "source": "sms",
        "text": "Electricity will be disconnected tonight.",
        "subject": "",
        "expected": "high",
    },
    {
        "name": "Job registration fee",
        "source": "sms",
        "text": "Job offer: pay a registration fee to join.",
        "subject": "",
        "expected": "high",
    },
    {
        "name": "Courier payment demand",
        "source": "sms",
        "text": "Your courier parcel requires a payment fee.",
        "subject": "",
        "expected": "medium",
    },
    {
        "name": "Lottery prize fee",
        "source": "sms",
        "text": "You won a lottery prize. Pay a fee to claim it.",
        "subject": "",
        "expected": "medium",
    },
    {
        "name": "Urgency language",
        "source": "sms",
        "text": "Final warning. Act now.",
        "subject": "",
        "expected": "medium",
    },
    {
        "name": "Email subject with arrest claim",
        "source": "email",
        "text": "Contact the listed officer.",
        "subject": "You are under digital arrest",
        "expected": "high",
    },
    {
        "name": "Odia-language message",
        "source": "sms",
        "text": "ଆପଣଙ୍କ ଖାତା ଯାଞ୍ଚ କରନ୍ତୁ",
        "subject": "",
        "expected": "unable_to_assess",
    },
    {
        "name": "Legitimate OTP safety advice",
        "source": "sms",
        "text": "Never share your OTP with anyone.",
        "subject": "",
        "expected": "not_high",
    },
    {
        "name": "Legitimate electricity maintenance",
        "source": "sms",
        "text": (
            "Electricity will be disconnected for "
            "scheduled maintenance tomorrow."
        ),
        "subject": "",
        "expected": "not_high",
    },
    {
        "name": "Ordinary appointment",
        "source": "sms",
        "text": "Your appointment is tomorrow at 10 AM.",
        "subject": "",
        "expected": None,
    },
    {
        "name": "Ordinary email",
        "source": "email",
        "text": "Please find the meeting agenda attached.",
        "subject": "Team meeting",
        "expected": None,
    },
    {
        "name": "Empty message",
        "source": "sms",
        "text": "",
        "subject": "",
        "expected": "unable_to_assess",
    },
]


def check_expectation(actual, expected):
    """
    Return MATCH, REVIEW, or OBSERVE.

    REVIEW means the example deserves human attention.
    It does not prove the detector is wrong.
    """
    if expected is None:
        return "OBSERVE"

    if expected == "not_high":
        if actual != "high":
            return "MATCH"
        return "REVIEW"

    if actual == expected:
        return "MATCH"

    return "REVIEW"


def main():
    counts = {
        "MATCH": 0,
        "REVIEW": 0,
        "OBSERVE": 0,
    }

    print("=" * 72)
    print("DRUSTI AI — DAY 3 SYNTHETIC CASE REVIEW")
    print("=" * 72)
    print("These are functional examples, not accuracy measurements.")
    print()

    for index, case in enumerate(CASES, start=1):
        result = analyze_text(
            text=case["text"],
            source=case["source"],
            subject=case["subject"],
        )

        risk = result["risk_level"]
        status = check_expectation(
            actual=risk,
            expected=case["expected"],
        )

        counts[status] += 1

        print(f"Case {index:02d}: {case['name']}")
        print(f"  Source:   {case['source']}")
        print(f"  Risk:     {risk}")
        print(f"  Expected: {case['expected'] or 'observe only'}")
        print(f"  Signals:  {', '.join(result['signals']) or 'none'}")
        print(f"  Status:   {status}")
        print()

    print("=" * 72)
    print("REVIEW SUMMARY")
    print("=" * 72)
    print(f"Total cases:       {len(CASES)}")
    print(f"Expectation match: {counts['MATCH']}")
    print(f"Needs review:      {counts['REVIEW']}")
    print(f"Observation only:  {counts['OBSERVE']}")
    print()
    print("Do not report these counts as model accuracy.")
    print("Review possible false positives with the team.")


if __name__ == "__main__":
    main()
